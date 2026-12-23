+++
title = "Scientists finally solved how H5N1 bird flu hid in dairy cows"
date = 2026-06-24
draft = true
description = "H5N1 moved through more than a thousand US dairy herds while causing little obvious illness. Work on the viral polymerase, receptor binding and the glycan architecture of the udder now explains why."

[taxonomies]
tags = ["research"]
+++

![Scientists have finally solved the mystery of why H5N1 bird flu behaved so differently when it jumped into U.S. dairy cattle. Credit: Shutterstock](/img/holstein-cow-with-ear-tags-on-pasture-looking_22cf06e7.webp)
*Scientists have finally solved the mystery of why H5N1 bird flu behaved so differently when it jumped into U.S. dairy cattle. Credit: Shutterstock*

Highly pathogenic avian influenza is supposed to be conspicuous. In poultry it kills most of a flock within days, which is exactly why surveillance systems are built to look for piles of dead birds. When H5N1 turned up in US dairy cattle in March 2024, it did almost the opposite: it settled in the udder, produced thickened, discolored milk and some mastitis, and spread through herd after herd while most infected animals looked fine.

By mid-2026 the B3.13 genotype had been confirmed in more than 1,070 herds across 17 states, with California accounting for roughly three-quarters of detections ([National Science Review](https://doi.org/10.1093/nsr/nwaf262); [USDA APHIS](https://www.aphis.usda.gov/news/agency-announcements/usda-builds-actions-protect-livestock-public-health-h5n1-avian-influenza)). Cattle were not previously considered a host for influenza A at all, and the conventional expectation was that H5N1 would need either large-scale reassortment or an outright switch in receptor preference before it could establish itself in a mammal. Neither happened. What happened instead was a set of small, individually unremarkable changes that together let an avian virus replicate in bovine cells, home in on mammary tissue, and cause a disease that looked like a routine udder problem.

Several lines of work published since 2024 now fit together into a fairly complete account.

## A polymerase that works with bovine ANP32A

Influenza's polymerase depends on the host protein ANP32A. Most avian ANP32A proteins carry a 33-amino-acid insertion that avian polymerases have evolved to exploit; mammalian versions, including the bovine one, lack it. This is the usual bottleneck on avian-to-mammal spillover.

Two groups converged on the same answer to how B3.13 got past it. A single PB2 substitution, **M631L**, is present in every cattle-derived sequence examined, and a second, **PA K497R**, in most of them. Structurally, M631L sits at the polymerase–ANP32 interface, and it adapts the polymerase to work with bovine ANP32 proteins, ANP32A in particular. The consequence is better replication in bovine mammary systems — and also in primary human airway cultures ([Nature Communications, January 2026](https://www.nature.com/articles/s41467-026-68306-6)).

A separate study reached the same gene from a different direction, finding that M631L conferred pathogenicity in mice comparable to the well-characterised PB2 E627K marker, and that it improves the virus's use of both bovine and human ANP32A ([Nature Communications, December 2025](https://www.nature.com/articles/s41467-025-67753-x)). Alongside it, that work catalogued further adaptive substitutions in cattle-derived viruses: established markers E627K, Q591R and D701N, plus the less familiar I647V, G685R and K736R.

Two details matter for interpretation. First, M631L is not new. It circulated in avian and human H5N1 strains during the 2013–2014 outbreaks in Cambodia and Vietnam without touching off a mammalian outbreak, which suggests the polymerase change was necessary but not sufficient. Second, while the B3.13 genotype's overall genome constellation came out of earlier reassortment between Eurasian H5N1 and North American low-pathogenicity avian viruses, M631L and K497R were not inherited that way. They accumulated in cattle after spillover, under selection in the new host.

Ongoing evolution in PB2 — E627K and a convergently arising D740N — raises polymerase activity and replication in mammalian cells further still. That is the part of the story that has not stopped moving.

## Why the udder and not the lungs

Replication competence alone would not have kept the virus quiet. A bovine-adapted H5N1 that grew in the respiratory tract would have produced obvious respiratory disease. The tissue tropism is a separate adaptation.

In late 2023, just before the dairy outbreak, a single hemagglutinin mutation appeared: **T199I**. It lies outside the receptor-binding site, but it increases flexibility within that site, and glycan microarray work on H5 from A/Texas/37/2024 showed the result is broader binding across glycans bearing terminal α2,3 sialic acids — the avian receptor ([Nature Communications, December 2024](https://www.nature.com/articles/s41467-024-54934-3)). This is a widening of avian-type binding, not a switch to human-type receptors. The same study detected no binding to α2,6 sialic acids at all, and Santos and colleagues subsequently showed with a dedicated glycan analysis that bovine H5N1 binds human-type α2,6 receptors poorly ([Nature, April 2025](https://www.nature.com/articles/s41586-025-08821-6)). For now, the receptor preference remains squarely avian.

The sharper question is why mammary tissue rather than airway, since α2,3-linked receptors are reported in both. A study led by Suresh Kuchipudi at the University of Pittsburgh School of Public Health, with glycomics from Lauren E. Pepi at Harvard Medical School, answered it by mapping the glycans rather than just the linkage ([Science Advances, June 2026](https://doi.org/10.1126/sciadv.aea2068)). Combining glycomics, linkage-specific lectin histochemistry, binding assays and high-resolution electron microscopy, the team found that the bovine mammary gland carries both N- and O-linked sialylated glycans in abundance, and binds clade 2.3.4.4b H5 more strongly than the older clade 2.2 H5. The bovine trachea, by contrast, carries O-linked sialic acids but no detectable N-linked ones — and showed no detectable H5 binding.

So the determinant is not simply whether α2,3 receptors are present, but how they are presented. N-linked sialylated glycans are plentiful in the udder and absent from the tracheal epithelium, which is a reasonable explanation for necrotizing mastitis in the absence of much respiratory involvement. Kuchipudi has described the udder as a "perfect breeding ground" for the virus. Earlier histology pointed the same way: mammary gland tissue in infected dairy cattle is rich in SA α2,3-gal receptors, and virus co-localises with them ([Emerging Infectious Diseases, July 2024](https://wwwnc.cdc.gov/eid/article/30/7/24-0689_article)). The practical value of the glycomics framework is that it can be run prospectively, on other species and other tissues, before the next surprise rather than after it.

## A disease that looked like something else

The clinical picture completed the disguise. A detailed study of one affected Ohio herd recorded clinical disease lasting about three weeks in 20.0% of adult cows (777 of 3,876), with milk losses of roughly 900 kg per affected cow over 60 days and estimated costs near $950 per clinical cow. Seroprevalence in the sampled animals was 89.4% (570 of 637), and 76.1% of them were subclinically infected ([Nature Communications, July 2025](https://www.nature.com/articles/s41467-025-61553-z)). Most infected cows, in other words, never looked sick. Physiological changes such as reduced rumination preceded visible signs even in those that did.

Nobody was looking for influenza as a cause of mastitis, so early cases plausibly read as environmental mastitis or a management problem. Surveillance tuned to mass mortality had nothing to catch.

How the virus actually moved between cows is less settled than the mechanism of infection. Because it replicates in mammary tissue and is shed at high titre in milk, contaminated milking equipment was the obvious first hypothesis. Experimental work has complicated it: in lactating dairy cattle, intramammary inoculation with as little as 10 TCID<sub>50</sub> establishes robust infection, yet the virus did not readily transmit via contaminated milking equipment or close contact under controlled conditions ([Lee et al., *Nature Communications*, May 2026](https://www.nature.com/articles/s41467-026-73490-6)). Alternative routes have been proposed, including oral-to-mammary spread through cross-nursing, supported by the finding that bovine oral tissue supports H5N1 binding and replication and that virus replicating in a calf's mouth can reach the udder during suckling ([National Science Review, July 2025](https://doi.org/10.1093/nsr/nwaf262)). The route remains open; the mammary tropism that makes any of it possible does not.

## Genotypes and the limits of voluntary surveillance

Two genotypes have dominated the US situation. B3.13 is the dairy cattle lineage responsible for nearly all herd infections and, so far, for generally mild human illness. D1.1 circulates in wild birds and poultry, and is the genotype behind the first severe human H5N1 case in the United States: a Louisiana resident over 65, hospitalised after exposure to a backyard flock in December 2024, who died on 6 January 2025 ([CDC](https://cdc.gov/media/releases/2024/m1218-h5n1-flu.html)). Sequencing suggested the virus had acquired mutations within that patient. The genotype split is a snapshot, not a rule, and the milder record of B3.13 in humans should not be read as a property of the lineage.

California declared a state of emergency on 18 December 2024, by coincidence the same day the CDC confirmed the Louisiana case; the proclamation was driven by the surge in dairy detections in the state, roughly half of which had been identified in the preceding month. Containment was slowed early on by resistance to testing on farms, and federal bulk milk testing and interstate movement orders came later ([USDA APHIS](https://www.aphis.usda.gov/news/agency-announcements/usda-builds-actions-protect-livestock-public-health-h5n1-avian-influenza)). The deeper problem is structural: a voluntary system designed to detect conspicuous, high-mortality disease is close to blind to a subclinical one.

## What it adds up to

No single adaptation would have produced a silent national outbreak. Polymerase compatibility without mammary tropism gives respiratory disease in cattle, which gets noticed. Mammary tropism with high mortality gets noticed too. It took the combination — a polymerase that works with bovine ANP32A, a hemagglutinin with broadened avian-type binding, a tissue whose glycan architecture the virus can use while the airway's it cannot, and a clinical course mild enough in most animals to pass for something mundane.

The risk signals are specific rather than general. M631L already enhances replication in human airway cultures. E627K and D740N are accumulating. A shift toward α2,6 binding has not happened and would change the picture sharply if it did. That combination argues for continuous genomic surveillance in dairy herds, and for using the glycan-mapping approach to check which other species and tissues are vulnerable before the virus gets there first.

## Sources

- [Polymerase mutations underlie early adaptation of H5N1 influenza virus to dairy cattle and other mammals | Nature Communications](https://www.nature.com/articles/s41467-026-68306-6)
- [Emergence of mammalian-adaptive PB2 mutations enhances polymerase activity and pathogenicity of cattle-derived H5N1 influenza A virus | Nature Communications](https://www.nature.com/articles/s41467-025-67753-x)
- [A single mutation in dairy cow-associated H5N1 viruses increases receptor binding breadth | Nature Communications](https://www.nature.com/articles/s41467-024-54934-3)
- [Bovine H5N1 binds poorly to human-type sialic acid receptors | Nature](https://www.nature.com/articles/s41586-025-08821-6)
- [Receptor basis of unusual tissue tropism of avian influenza H5N1 clade 2.3.4.4b virus in cattle | Science Advances](https://doi.org/10.1126/sciadv.aea2068)
- [Sialic Acid Receptor Specificity in Mammary Gland of Dairy Cattle Infected with Highly Pathogenic Avian Influenza A(H5N1) Virus | Emerging Infectious Diseases](https://wwwnc.cdc.gov/eid/article/30/7/24-0689_article)
- [The impact of highly pathogenic avian influenza H5N1 virus infection on dairy cows | Nature Communications](https://www.nature.com/articles/s41467-025-61553-z)
- [Dairy cows infected with influenza A(H5N1) reveals low infectious dose and transmission barriers | Nature Communications](https://www.nature.com/articles/s41467-026-73490-6)
- [H5N1 virus invades the mammary glands of dairy cattle through 'mouth-to-teat' transmission | National Science Review](https://doi.org/10.1093/nsr/nwaf262)
- [Scientists finally solved how H5N1 bird flu hid in dairy cows | ScienceDaily](https://sciencedaily.com/releases/2026/06/260620100315.htm)
- [CDC Confirms First Severe Case of H5N1 Bird Flu in the United States](https://cdc.gov/media/releases/2024/m1218-h5n1-flu.html)
- [Protect Livestock and Public Health from H5N1 Avian Influenza | USDA APHIS](https://www.aphis.usda.gov/news/agency-announcements/usda-builds-actions-protect-livestock-public-health-h5n1-avian-influenza)
</content>
