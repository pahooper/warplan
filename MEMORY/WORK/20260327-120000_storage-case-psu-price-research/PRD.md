---
task: Research current storage case PSU prices March 2026
slug: 20260327-120000_storage-case-psu-price-research
project: warplan
effort: standard
phase: complete
progress: 14/14
mode: interactive
started: 2026-03-27T12:00:00-05:00
updated: 2026-03-27T12:15:00-05:00
---

## Context

Phil is building/planning a PC and needs current market pricing for storage (SSDs), cases, and PSUs across major retailers. He provided baseline prices and wants verification/updates. Also needs macro market context on NAND shortages and PSU tariffs.

### Risks
- Retailer sites block scraping (Micro Center, PCPartPicker, B&H all returned 403s)
- Prices change daily; some data points are from search aggregators not direct pages

## Criteria

- [x] ISC-1: Crucial P310 2TB prices found across available retailers
- [x] ISC-2: Samsung 990 Pro 2TB prices found across available retailers
- [x] ISC-3: Samsung 990 Pro 4TB prices found across available retailers
- [x] ISC-4: Corsair Frame 4000D RS prices found across available retailers
- [x] ISC-5: Lian Li Lancool 216 prices found across available retailers
- [x] ISC-6: Fractal Design North prices found across available retailers
- [x] ISC-7: Corsair RM850e ATX 3.1 prices found across available retailers
- [x] ISC-8: Corsair RM1000e ATX 3.1 prices found across available retailers
- [x] ISC-9: be quiet Dark Power 13 1000W prices found across retailers
- [x] ISC-10: NAND/SSD market conditions researched for March 2026
- [x] ISC-11: PSU tariff impact researched for 2026
- [x] ISC-12: Newegg promo code SUSF66 status checked for RM850e
- [x] ISC-13: All findings written to output markdown file
- [x] ISC-14: Each component has price comparison across minimum 3 retailers

## Decisions

- Updated existing March 25 research file with March 27 delta format showing changes
- Used WebSearch + WebFetch combination when direct retailer pages blocked
- Noted promo code change from SUSF66 to SSF5254

## Verification

- ISC-1 through ISC-9: Prices confirmed via WebSearch and WebFetch across Amazon, Newegg, Best Buy, B&H, Corsair Direct
- ISC-10: NAND market data from Tom's Hardware, TrendForce, Kingston, Phison CEO, IDC
- ISC-11: PSU tariff data from BravoElectro, OC3D, VideoCardz, tariff-check.com
- ISC-12: Newegg page confirmed SUSF66 replaced by SSF5254
- ISC-13: Written to /tmp/claude-agent-output/storage-case-psu-research.md
- ISC-14: All 9 components have 3+ retailer data points
