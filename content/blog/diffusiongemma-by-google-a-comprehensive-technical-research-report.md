+++
title = "DiffusionGemma by Google: A Comprehensive Technical Research Report"
date = 2026-06-11
draft = true
description = "A technical look at DiffusionGemma, Google DeepMind's experimental open-weights diffusion language model built on Gemma 4: how its parallel denoising works, how fast it is, and where it falls short of autoregressive Gemma 4."

[taxonomies]
tags = ["research"]
+++

![DiffusionGemma](https://storage.googleapis.com/gweb-uniblog-publish-prod/images/Diffusion_Gemma_Social.width-1300.png)
---

On June 10, 2026, Google DeepMind released DiffusionGemma, an experimental open-weights language model that generates text by diffusion rather than one token at a time. It reuses the Gemma 4 26B A4B architecture, a Mixture-of-Experts model with 25.2B total and 3.8B active parameters, and adds a discrete diffusion head that denoises 256 tokens in parallel. Google's headline claim is up to 4× faster generation on dedicated GPUs in single-user settings. Google is also upfront that output quality is lower than standard Gemma 4 ([Google Blog](https://blog.google/innovation-and-ai/technology/developers-tools/diffusion-gemma-faster-text-generation/)).

This post covers how the model works, what the published numbers say, and what is still unknown.

## Why diffusion for text

Diffusion models have dominated image and audio generation for several years, but language is harder: Gaussian noise has no natural meaning over a finite vocabulary of token IDs. Recent discrete diffusion work gets around this by corrupting tokens directly (masking them or swapping in random ones) and training the model to recover the original sequence.

Google says DiffusionGemma combines Gemma 4 with its earlier [Gemini Diffusion](https://blog.google/innovation-and-ai/models-and-research/google-deepmind/gemini-diffusion/) research. Gemini Diffusion was only ever shown as an experimental research model, and neither announcement explains how the two are related technically. What is new is that a diffusion decoder now sits on top of a modern instruction-tuned backbone, ships as open weights, and runs in the standard inference stacks.

## Architecture

The weights follow the Gemma 4 26B A4B layout: 128 experts plus one shared expert, with 8 routed per token ([model card](https://huggingface.co/google/diffusiongemma-26B-A4B-it)). Because the architecture matches Gemma 4, Google notes that serving frameworks "only need to implement a denoising step" to support it ([Google Developers Blog](https://developers.googleblog.com/diffusiongemma-the-developer-guide/)).

The vLLM team describes the same weights running in two modes. In encoder mode the model uses causal attention and writes to the KV cache; this runs for prompt prefill and again when a finished block is committed. In decoder mode it uses bidirectional attention over the current canvas and reads the KV cache, and this is where denoising happens. A small gated MLP also feeds the previous step's softmax back into the canvas embeddings (self-conditioning) ([vLLM Blog](https://vllm-project.github.io/2026/06/10/diffusion-gemma)).

## How generation works

Google calls the approach Uniform State Diffusion. Generation starts from a 256-token canvas filled with random tokens from the vocabulary, not mask tokens. Each step predicts every position at once, and the sampler decides which predictions to keep. The defaults on the model card are:

- a maximum of 48 denoising steps;
- a temperature that decays linearly from 0.8 to 0.4;
- an entropy-bound selection rule (bound 0.1). The lowest-entropy positions are accepted until their accumulated entropy would exceed the budget, and the rest are fully re-noised;
- adaptive stopping once average canvas entropy falls below 0.005 and the top predictions are unchanged for two consecutive steps.

The re-noising step is what lets the model revise itself. A token accepted early can still be replaced later if the rest of the canvas makes it look unlikely, which an autoregressive decoder cannot do.

Outputs longer than 256 tokens use block autoregressive diffusion. Once a block converges it is committed to the KV cache and a fresh random canvas is started, conditioned on everything before it. Generation is therefore parallel within a block and sequential across blocks. The model card lists a 256K-token context window.

The speed argument comes down to arithmetic intensity. Autoregressive decoding at batch size 1 is memory-bandwidth bound, since the weights and KV cache are read once per generated token. Denoising a 256-token canvas does far more computation per weight read, so a GPU with spare compute can produce many tokens per pass. Google's footnotes spell out the limits. The gain depends on "exploiting the high arithmetic intensity of accelerators," unified-memory machines such as Apple Silicon Macs may see little speedup over Gemma 4, and in high-QPS cloud serving, where autoregressive batching already saturates compute, parallel decoding brings diminishing returns and can raise serving costs.

## Capabilities

![Gemma4](https://storage.googleapis.com/gweb-uniblog-publish-prod/images/gemma-4_blog_keyword_meta-dark.width-1300.png)

Google's launch posts describe text generation only, but the model cards list more. Inputs can be text, images (with a configurable budget of 70 to 1,120 visual tokens per image), and video up to 60 seconds sampled at 1 fps. Output is text. The model supports 35+ languages out of the box and was pre-trained on data covering 140+. Like Gemma 4, it has an optional thinking mode: putting `<|think|>` in the system prompt turns it on, and the reasoning comes back wrapped in `<|channel>thought ... <channel|>` before the answer ([model card](https://huggingface.co/google/diffusiongemma-26B-A4B-it); [NVIDIA NVFP4 card](https://huggingface.co/nvidia/diffusiongemma-26B-A4B-it-NVFP4)).

## Quality versus Gemma 4

The official model card compares DiffusionGemma with autoregressive Gemma 4 26B A4B:

| Benchmark | DiffusionGemma 26B A4B | Gemma 4 26B A4B |
|---|---|---|
| MMLU Pro | 77.6% | 82.6% |
| GPQA Diamond | 73.2% | 82.3% |
| AIME 2026 (no tools) | 69.1% | 88.3% |
| HLE (no tools) | **11.0%** | 8.7% |
| HLE (with search) | 11.9% | 17.2% |
| LiveCodeBench v6 | 69.1% | 77.1% |
| Codeforces Elo | 1429 | 1718 |
| MMMU Pro | 54.3% | 73.8% |
| MATH-Vision | 70.5% | 82.4% |
| OmniDocBench 1.5 (edit distance, lower is better) | 0.319 | **0.149** |
| MRCR v2 8-needle 128K | 32.0% | 44.1% |

Source: [Hugging Face model card](https://huggingface.co/google/diffusiongemma-26B-A4B-it).

DiffusionGemma comes out ahead on only one row, HLE without tools, and the margin there is small on a benchmark where both models score near the floor. Everywhere else it trails, usually by 5 to 10 points. The gaps are larger on vision (19.5 points on MMMU Pro, 12 on MATH-Vision), on AIME 2026 (19 points), and on competitive programming (about 290 Elo on Codeforces). Document parsing is also clearly worse: OmniDocBench is an edit-distance metric, so DiffusionGemma's 0.319 is roughly double Gemma 4's error.

The intuitive case for diffusion is that local self-correction should help on structured or constraint-heavy outputs. These numbers don't show that at the level of general benchmarks. Long chains of reasoning and code still favour the autoregressive model, and the 256K context is less useful in practice than for Gemma 4, judging by the long-context MRCR gap. Google's own guidance is direct: "For applications that demand maximum quality, we recommend deploying standard Gemma 4" ([Google Blog](https://blog.google/innovation-and-ai/technology/developers-tools/diffusion-gemma-faster-text-generation/)).

## Speed

Published single-user throughput figures:

| Hardware | Throughput | Source |
|---|---|---|
| NVIDIA H200, FP8 | 1,288 tokens/s (~6× AR baseline, ~3× MTP baseline) | vLLM |
| NVIDIA H100, FP8 | 1,008 tokens/s (~5× AR, ~2.6× MTP) | vLLM |
| NVIDIA H100 | 1,000+ tokens/s | Google, NVIDIA |
| NVIDIA GeForce RTX 5090 | 700+ tokens/s | Google |
| NVIDIA DGX Station (748 GB coherent memory) | up to 2,000 tokens/s | NVIDIA |
| NVIDIA DGX Spark (128 GB unified memory) | ~150 tokens/s | NVIDIA |

The vLLM measurements are useful because they include a multi-token-prediction (MTP) baseline as well as plain autoregressive decoding. Against MTP, an existing speculative-style speedup for autoregressive models, the advantage shrinks to roughly 2.6–3×. The DGX Spark figure fits Google's caveat about unified-memory systems: lots of memory, comparatively little compute. All of these are batch-size-1 numbers, so they describe latency for one user, not aggregate serving throughput ([vLLM Blog](https://vllm-project.github.io/2026/06/10/diffusion-gemma); [NVIDIA Blog](https://blogs.nvidia.com/blog/rtx-ai-garage-local-gemma-diffusion/)).

Quantized to 4 bits, the model fits in about 18 GB of VRAM, so it runs on a single high-end consumer card. Community GGUF builds list roughly 15–17 GB for Q4_K_M and 52 GB for BF16 ([Tony Reviews Things](https://www.tonyreviewsthings.com/diffusiongemma-google-announcement/)).

## Availability and tooling

The weights are released under Apache 2.0. Day-zero support covers Hugging Face Transformers, vLLM (its first natively supported diffusion LLM), SGLang, and MLX. Fine-tuning is supported through Google's Hackable Diffusion JAX toolbox, Unsloth, and NVIDIA NeMo. The model is also hosted on Google Cloud Model Garden and NVIDIA NIM, and NVIDIA publishes an NVFP4 checkpoint. llama.cpp support depends on a new sampler; the pull request ([#24423](https://github.com/ggml-org/llama.cpp/pull/24423)) was opened on launch day and is still open as of this writing.

Google's fine-tuning demo uses Sudoku, a good fit for a bidirectional model because each cell depends on cells to its right as well as its left. The base model solves essentially none of the puzzles (about 0%). After a simple supervised fine-tune it solves 80%, and adaptive stopping cuts the steps needed from 48 to about 12 ([Google Developers Blog](https://developers.googleblog.com/diffusiongemma-the-developer-guide/)). The demo says more about how well the model adapts to constrained tasks than about its general ability, but it shows the re-noising mechanism doing real work.

Google pitches the model for "speed-critical, interactive local workflows" such as in-line editing and rapid iteration. Plausible uses follow from that: code infilling, short agent steps where per-call latency dominates, and constraint-satisfaction tasks after task-specific fine-tuning. Document and chart parsing look less promising given the OmniDocBench and MMMU Pro results.

## Open questions

There is no technical report or arXiv paper yet. The training recipe for the diffusion head, the data used, and how much of Gemma 4's capability survives conversion are all undocumented beyond the model card. The relationship to Gemini Diffusion remains vague. The speed claims come from Google, NVIDIA, and vLLM measurements under favourable conditions (single user, high-end NVIDIA GPUs), and independent latency comparisons against well-tuned speculative decoding would be more informative than comparisons against plain autoregressive decoding.

My read: DiffusionGemma is the most practical open diffusion LLM so far and a credible demonstration that parallel decoding can cut single-user latency at this scale. It is not a quality replacement for Gemma 4, and Google doesn't claim it is. Whether the quality gap closes with better training, or whether diffusion stays a niche for latency-bound and constraint-heavy tasks, is the interesting question to watch.

## Sources

1. [DiffusionGemma: 4x faster text generation — Google Blog](https://blog.google/innovation-and-ai/technology/developers-tools/diffusion-gemma-faster-text-generation/)
2. [DiffusionGemma: The Developer Guide — Google Developers Blog](https://developers.googleblog.com/diffusiongemma-the-developer-guide/)
3. [google/diffusiongemma-26B-A4B-it — Hugging Face model card](https://huggingface.co/google/diffusiongemma-26B-A4B-it)
4. [NVIDIA Accelerates Google DeepMind's DiffusionGemma for Local AI — NVIDIA Blog](https://blogs.nvidia.com/blog/rtx-ai-garage-local-gemma-diffusion/)
5. [nvidia/diffusiongemma-26B-A4B-it-NVFP4 — Hugging Face](https://huggingface.co/nvidia/diffusiongemma-26B-A4B-it-NVFP4)
6. [DiffusionGemma: The First Diffusion LLM Natively Supported in vLLM — vLLM Blog](https://vllm-project.github.io/2026/06/10/diffusion-gemma)
7. [Gemma 4: Byte for byte, the most capable open models — Google Blog](https://blog.google/innovation-and-ai/technology/developers-tools/gemma-4/)
8. [Gemini Diffusion — Google Blog](https://blog.google/innovation-and-ai/models-and-research/google-deepmind/gemini-diffusion/)
9. [DiffusionGemma: Google's Fastest Local LLM Runs on Your GPU — Tony Reviews Things](https://www.tonyreviewsthings.com/diffusiongemma-google-announcement/)
