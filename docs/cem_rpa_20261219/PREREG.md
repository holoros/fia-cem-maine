# Pre-registration, CEM toward RPA 2020 FDM (frozen 2026-12-19 before any run)
Target: RPA 2020 (WO-GTR-102) Ch.6 Fig 6-34 North region, forest remaining forest total ecosystem carbon, 2020-2070, four scenarios (LM, HL, HM, HH). Digitized from the figure, approximate and UNVERIFIED (about +/-0.05 BMT C): stock 2020 ~14-15 BMT, 2070 ~15.55 to 16.0 BMT; annual change ~40 MMT C/yr in 2020 declining to ~8 to 15 by 2070. No "baseline" scenario exists in RPA.
Scale-free metrics only: (M1) trajectory shape = stock(t)/stock(2025) over 2025-2070; (M2) mean annual relative change; (M3) late-minus-early rate ratio (rate 2060-70 / rate 2025-35). RPA-derived: M1(2070) ~ 1.05 to 1.07 (digitized, 2020 to 2070); M3 ~ 0.2 to 0.4. CEM is aboveground carbon, six states (ME NH VT MI WI MN), RPA is 20-state North total ecosystem C; absolute levels are NOT compared.
Arms: A0 current (min_donors 1); A1 RPA donor rule (min_donors 20, coarse pass accepts any); then second stage harvest alignment (price-driven, fixed against Maine rate ~0.10 per 5-yr) only after A1 is scored.
Config otherwise unchanged: 5-yr cycles, 10 cycles, economic harvest on, seed 42, same input data (fiadb_frozen_20261127).
Gates: matched fraction >= 99% after coarse pass; no negative stocks; 2025 starting AGC within 5% between arms; headline ratios by second code path from raw summaries.
Any change after this point is logged as a deviation.

## Deviations logged 2026-12-19 (before any result)
D1: n_sims 5 per arm (RPA uses 100); means only compared. D2: planting module 04 absent from mirror, so planting after harvest disabled (FCEM_NO_PLANTING=1) in all arms; planted flag set FALSE. D3: firebreather lacks rFIA, so FIA CSVs (frozen 20261127) packaged to fia_db_<ST>.rds with the repo's donor-state lists. D4: tidyverse shim and here installed in ~/R/library. D5: ME A1 arm = the test run (same settings).
Code edits (backups in backup/): 02_cem_matching.R (min_donors), 00_config.R (planting env switch), 06_projection_engine.R (planted flag).

## Deviation update 2026-12-19 (Aaron: include planting). D2 reversed: 04_planting_model.R restored from Cardinal (md5 b9840ef9, planting coefficients hard-coded in module); all arms run with planting. Non-planting runs aborted unfinished (nopl_aborted/). ME gets a formal A1 run (test no longer reused).

## Stage 2 (Aaron, 19 Dec: options 1 and 2). A0 = current rule (scored first: ME M1 0.68, NH 0.67 vs RPA ~1.05-1.07). A1 = min_donors 20, harvest unchanged. A2 = A1 + --fixed_harvest_rate 0.10 per 5-yr cycle (Maine-calibrated rate applied to all six states; single-state calibration is a stated limitation; intensity stays donor-based).

## Finding 2026-12-20: with use_economic_model TRUE (default) the fixed_harvest_rate branch in 06_projection_engine.R is unreachable (economic branch sets final_harvest = donor harvested OR econ draw), so first A2 launch was identical to A1 (NH harvest_c1 0.348 both). A2 invalidated (a2_invalid/) and relaunched with --no_econ --fixed_harvest_rate 0.10. A1 scored worse than A0 on ME/NH (M1 0.58/0.60 vs 0.68/0.67).

## Finding, 20 Dec 04:50 UTC: condition attrition (open defect, all arms)
BAU n_conditions falls ~58% over 10 cycles in ME (A0 5722 to 2223; A2 5036 to 2352), similar in NH and VT, despite the "carry forward unmatched" patch (06_projection_engine.R ~l.377). Mean carbon is over survivors, so M1 may carry survivorship bias. Cause not yet traced. M1 scores are comparable across arms (same engine) but not yet verified as a stock trend.
## Scores 20 Dec (BAU, M1 = C10/C1; RPA ~1.05 to 1.07, digitized, UNVERIFIED)
A0 0.55-0.69 (6 states). A1 0.58-0.68 (ME NH VT MI WI; MN running). A2: ME .832 NH .823 VT .850 MI 1.016 WI .941 MN .914; harvest_c1 .099-.100 in all six.

## Bug fix 20 Dec 05:55 local (deviation D6): subject_row collision in CEM passes
02_cem_matching.R: subject_row = row_number() restarted in each of the 3 coarsening passes, so after bind_rows distinct subjects shared a subject_row and apply_scenario_bias (group_by(subject_row), one donor each) silently dropped matched subjects (NH cycle 1: 5535 matched, 3693 selected). Fix: offset subject_row by k*1e6 per pass k. Trace on NH 3 cycles after fix: selected = matched (5535, 5213, 4919), total conditions constant 5574. Old arms A0/A1/A2 kept as reference (suffix pre-fix); rescoring as B0 (original rule), B2 (20 donors, fixed 0.10), six states. Pre-fix file: backup/02_cem_matching_PREV_20261220.R. Applies to any other result produced by this repo version.
