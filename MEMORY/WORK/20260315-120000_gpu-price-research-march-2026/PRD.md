---
task: Research GPU prices and news March 2026
slug: 20260315-120000_gpu-price-research-march-2026
project: warplan
effort: standard
phase: complete
progress: 10/10
mode: interactive
started: 2026-03-15T12:00:00-05:00
updated: 2026-03-15T12:08:00-05:00
---

## Context

Phil needs current pricing and market intelligence for three NVIDIA RTX 50-series GPUs (5070 Ti, 5080, 5090) as of March 2026. This includes street prices from major retailers, supply chain news (GDDR7 shortage, tariffs), software updates (DLSS 4.5), and promotional bundles. Output goes to /tmp/claude-agent-output/gpu-research.md.

### Risks

- Search results may lag actual prices by hours/days
- Micro Center prices not well-indexed in web search results
- Bundle end dates may vary by retailer vs NVIDIA official page

## Criteria

- [x] ISC-1: RTX 5070 Ti prices from Amazon, Newegg, Best Buy, Micro Center documented
- [x] ISC-2: RTX 5070 Ti ASUS EOL and GDDR7 shortage impact documented
- [x] ISC-3: RTX 5080 prices from Amazon, Newegg, Best Buy, Micro Center documented
- [x] ISC-4: RTX 5080 AIB models at MSRP identified
- [x] ISC-5: DLSS 4.5 Dynamic MFG 6x launch status documented
- [x] ISC-6: Resident Evil Requiem bundle status documented
- [x] ISC-7: RTX 5090 prices from Newegg, Amazon 3P, Best Buy documented
- [x] ISC-8: RTX 5090 supply improvement status documented
- [x] ISC-9: RTX 50 series tariff impact 2026 documented
- [x] ISC-10: GDDR7 shortage 2026 latest news documented

## Decisions

- Updated the existing gpu-research.md rather than creating a fresh file, preserving Micro Center data from prior research
- Flagged RE Requiem bundle date discrepancy (March 16 vs March 30) as a key finding

## Verification

- ISC-1: Prices from Amazon ($999), Newegg ($859-$1649), Best Buy ($1000-$1300), Walmart ($830), Micro Center ($750-$1010) all documented
- ISC-2: Full ASUS EOL timeline with 5 steps and sources documented; GDDR7 impact on production cuts documented
- ISC-3: Prices from Amazon ($1249), Newegg ($999-$1599), Best Buy ($999 FE), Micro Center ($999-$1400) documented
- ISC-4: MSI Shadow 3X OC, Zotac Solid Core, PNY OC identified at $999 MSRP with Tom's Hardware sources
- ISC-5: March 31 launch confirmed with NVIDIA/VideoCardz/PC Gamer sources; 6x mode details, 20 new games listed
- ISC-6: Bundle period Feb 10 - Mar 16 documented with redemption deadline Apr 16; discrepancy with Mar 30 flagged
- ISC-7: Newegg ($2910-$5000+), Amazon ($4199), Best Buy FE ($1999 sells out instantly) documented
- ISC-8: 6-7 month shortage timeline, April turning point, TSMC 30% allocation increase, July-Aug normalization documented
- ISC-9: Tariff threats, ASUS factory price increases, 15% Q1 price rise, European price drops documented
- ISC-10: 40% production cuts, GDDR7 deprioritized for DDR5, 20% DRAM wafer capacity for AI, mid-range hardest hit documented
