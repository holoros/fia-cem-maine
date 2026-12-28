# Stress test of all models, pre-registration (frozen 2026-12-19 22:5x ET, before any stress run)
Scope (Aaron, 19 Dec): full battery incl. input perturbation. Models: CEM (this job), CBM gated and CBM af (Gompertz), LANDIS-II capped, OSM, AcadianGY 14.1, 14.3 (acd), six states where a run exists; Maine first.
Battery per model (each cell reported as a range, never a single run):
 S1 harvest sweep: 0, 1, 2, 4 % area yr-1, 100 yr where the engine allows (50 yr otherwise).
 S2 realization check: realized removals / requested removals per year; FAIL if year 10 to 50 mean < 0.5 of target or year-10/year-1 ratio outside [0.5, 1.5] (CBM trace found 0.06).
 S3 input perturbation: start stock +/-10%, growth curve scale +/-10%, mortality +/-20%; report headline ranges.
 S4 Bakuzis law-like checks (bakuzis-assessment): Reineke slope, site ordering, Eichhorn, Sukachev, mass balance (stock change = growth - mortality - removals within 2%).
 S5 benchmark anchors: FIA stock, FIA net growth, FIA removals (deck/NRS-126), RPA North shape (digitized, unverified).
Gates: any S2 FAIL or mass-balance FAIL blocks use of that model's harvest scenarios in the report until explained. No hand-set constants to meet a gate (F16).
Known findings entering the battery: CBM gated h2pct uses sort_type 3 (sort by softwood age) on 315 coarse records, removals decay 4.5 to 0.24 Tg C yr-1 (reproduced exactly, 12-yr rerun); CEM economic branch makes fixed_harvest_rate unreachable unless --no_econ; CEM A0 M1 0.55 to 0.69, A1 ME/NH 0.58/0.60, A2 ME/NH 0.83/0.82 vs RPA ~1.05 to 1.07 (digitized, unverified).

## Scope addition (Aaron, 19 Dec 22:39 ET): FVS, LANDIS, yield curves
Added models: FVS (fvs-modern NE variant and FVS-ACD 14.x), LANDIS-II (capped and registered tables), yield curves (fia_curves, CBM growth_and_yield Gompertz and LANDIS-derived curves).
Yield-curve specific checks (Y1 to Y4): Y1 asymptote and 100-yr extrapolation stay inside the FIA p99 stock for the forest type; Y2 monotone increasing then saturating (no collapse after the data range); Y3 curve start (age 0 to 20) not above FIA young-stand stock; Y4 area-weighted curve stock at start reproduces the FIA stock within 10%.
FVS and LANDIS get S1 to S5 as for other engines; LANDIS S3 perturbs ANPPmax and BiomassMax by +/-10% (capped table b08af1f8 vs registered b7336118), seed fixed 1234.
Order: CBM fix test, Maine CBM cbm_af, yield curves (cheap, no new simulation), then engine reruns by cost.

## Scope change (Aaron, 19 Dec 22:40 ET): use FVS-ACD 14.4 (not 14.1 or 14.3) as the ACD engine in the stress test; 14.1 and 14.3 only as already-scored reference rows.
Engine pin: FVS-ACD 14.4 runs through the Riverwood bridge (~/jobs/riverwood_nb_20261218/10_run144_nb.sh, arms under ~/fvsacd142/state/work/arms: x144i15, x144i15h, x144m4, x144m4e). PINNED: 14.4 of record = arm x144m4e (x144m4 + optional plot ESI), per header comments in 11_launch_rgn.sh, 18_launch_pct.sh and 10_arm_nb.sh (Riverwood). Engine file md5 still to record at run time.

## PLAN UPDATE 20 Dec 2026 (supersedes the order above; deviations logged, nothing hand-tuned)
Findings that change the plan:
 F-A  CEM engine defect (subject_row collision across the 3 CEM passes) silently dropped matched subjects (NH cycle 1: 5535 matched, 3693 selected; ~58% of conditions lost over 10 cycles). Fixed 20 Dec (PREREG.md D6). Every earlier CEM number from this repo version is pre-fix: the A0/A1/A2 scores, the CEM scorecard rows (Maine CEM 53.3 etc.) and any CEM trajectory in the report and manuscript. Rerun arms B0, B2 (six states) are the first post-fix CEM numbers. Whether the scorecard CEM rows change must be tested by rerunning the registered CEM cell with the fix (new step R1 below).
 F-B  cbm_gated h2pct (ME, MN) used sort_type 3 on harvest events and collapsed (ME removals 4.5 -> 0.27 Tg C/yr by yr 10; MN 1.82 -> 0.43). sort_type 1 exhausts memory (>94 GB); sort_type 2 sustains removals (ME 4.9 -> 3.1, mean 3.3; MN 3.8 -> 1.8, MN test also moved DISTNAT rows to sort 2, so it is a looser test). Fixed ME stock under 2%: 472.0 / 458.1 / 456.0 / 462.2 Tg C (yr 0/10/25/50) vs 472.0/515.8/611.8/763.7 collapsed. These cbm_gated h2pct runs are NOT in the technical report or manuscript (checked 20 Dec: both cite only CBM with Gompertz curves for Maine 2.0% runs).
 F-C  Maine Gompertz (cbm_af) 2% run EXISTS at /fs/scratch/PUOM0008/crsfaaron/mmframe/h2pct_20261218/out_cbm_af/harvest_2pct (hmult 0.7134, calibrated mean removals 4.05 Tg C/yr in 2026-2075 window per cbm_af_h2pct.json; flux Production columns 3.34 early to 2.35 at the end of horizon, no collapse). The report's Gompertz Maine 2.0% paragraph (323.6 -> 332.6 Tg C, 201.4 Tg C removed) is consistent with that sustained schedule. No report or manuscript edit needed for CBM; no hand edit made.
Revised order (execution status in brackets):
 R0 [done] pin ACD 14.4 arm = x144m4e.
 R1 [running] CEM B0/B2 six states, post-fix; then registered-cell CEM rerun for the scorecard rows if Aaron wants the report updated (decision needed because it changes published scorecard numbers).
 R2 [running] S1 harvest sweep 0/1/2/4% for CBM gated ME with sort_type 2 (job s1sweep, Cardinal, ~min). S2 realization checks on the same output.
 R3 [pending] S1 to S5 for CEM (post-fix, ME first), then OSM, AcadianGY 14.4 (x144m4e via the Riverwood bridge; needs a harvest-capable driver, not yet confirmed), LANDIS-II capped (3-run limit), FVS NE (fvs-modern), yield curves Y1 to Y4. Gate: no hand-set constants (F16).
 R4 [pending] S3 perturbation (start stock +-10%, growth +-10%, mortality +-20%) on every engine that exposes those inputs; engines that do not are flagged, not skipped silently.
Not run, flagged: CBM start stock (checks 1 to 3 of validate_cbm_me.py FAIL: 67.4 vs 46.8 to 59.9 Mg C/ha) depends on the ag_live definition including foliage and the carbon fraction; the report's Gompertz Maine start (323.6 Tg C) is near NRS-126 332 Tg C.

## S1 result, CBM gated ME, sort_type 2 (20 Dec 2026; Cardinal ~/cbm_validate_20261219/prop/s1_sweep_ME.csv, job s1sweep)
rate %/yr: 0 / 1 / 2 / 4. ag_live Tg C yr0 472.0 all; yr10 537.2 / 494.4 / 458.1 / 395.1; yr50 799.0 / 596.2 / 462.2 / 287.5.
Relative 50-yr change: +69.3% / +26.3% / -2.1% / -39.1%. Mean removals Tg C/yr: 0 / 2.06 / 3.39 / 5.10 (yr1 0 / 2.58 / 4.92 / 9.29; yr10 0 / 2.06 / 3.69 / 6.06; yr50 0 / 2.06 / 3.10 / 3.99).
S2 (yr10/yr1 in [0.5,1.5]): 1% 0.80 PASS; 2% 0.75 PASS; 4% 0.65 PASS. Response monotone in rate. Removals at 4% fall 57% by yr 50 as stock is depleted (biologically expected; event targets are fixed in ha, removal per ha falls with stock).
Note: only DIST01/DIST05 rows sort_type 2; target = original 2% area x multiplier. S3 to S5 for this engine pending.

## S3 result, CBM gated ME, growth +-10% (20 Dec 2026, Cardinal job 18117599, ~/cbm_validate_20261219/prop/s3_growth_ME.csv)
Perturbation: growth_and_yield volume columns x0.9 / 1.0 / 1.1; 2% area harvest, sort_type 2, 50 yr. Note: the yield curves also set the spin-up start stock, so growth and start stock move together (confounded; start stock +-10% on its own is not separable here).
growth mult 0.9 / 1.0 / 1.1: ag_live (Tg C) yr0 434.0 / 472.0 / 510.6; yr10 420.3 / 458.1 / 496.5; yr50 419.4 / 462.2 / 506.0. Change yr0 to yr50 -3.4% / -2.1% / -0.9%.
Mean removals (Tg C/yr) 3.07 / 3.39 / 3.71 (-9.5% / +9.5%); yr1 4.46 / 4.92 / 5.37; yr50 2.80 / 3.10 / 3.39. Removals yr50/yr1 0.63 / 0.63 / 0.63 (S2 uses yr10/yr1; yr10 not logged here).
Reading: response is monotone and about proportional to the perturbation; the sign of the 50-yr stock trend does not change within +-10%.
Flags (not run, not skipped silently): mortality +-20% is not exposed in the gated SIT (CBM-CFS3 turnover and decay parameters sit in the AIDB; not perturbed); start stock +-10% as inventory area scaling is linear and uninformative.
Still pending: CEM S1 to S5 (firebreather cores held by cem_B jobs), CBM gated ME S4 and S5, other engines.

## T3 inventory of harvest-capable drivers (20 Dec 2026, 18:00 UTC)
OSM, AcadianGY 14.1 (acd141), AcadianGY 14.3 (acd143): harvest-capable. Drivers: t5_rerun/engines/treelist/run_treelist.py (--engine osm|acd141) and a2_acd143/code/run_treelist143.py, as used in h2pct_20261218/h2pct_treelist.sbatch (area-targeted schedule, frozen Maine design). Cost: Maine run is 48 cpus, 160 GB, up to 3 h on Cardinal per engine (OSC budget; not launched).
FVS-ACD 14.4 (arm x144m4e): NOT RUNNABLE AS IS for harvest scenarios. The pinned engine files are ~/fvsacd142/state/work/arms/x144m4e/AcadianGY.R md5 a6a8a72efa8e9594fdda54eded5d0c08 and customRun_fvsRunAcadian.R md5 94f1de88a136c9d05d19ffed877c3cc5. The only driver for it is the Riverwood bridge (10_run144_nb.sh), a no-thinning 100-yr plot projection (SILC_CUT=0 is ingrowth cut point, no harvest schedule). The multi-model treelist harness has only acd141 and acd143 engines (run_treelist.py choices osm, acd141; acd143 via its own script); an acd144 adapter would be new code and needs Aaron's yes.
LANDIS-II (capped table md5 b08af1f8 vs registered b7336118), FVS NE (fvs-modern), fia_curves: adapters exist under t5_rerun/engines (landis, fvs, fia_curves); harvest driver and cost not yet confirmed here. Not run.
Nothing launched in T3; no new model code written.

## T3 result, tree-list engines from the existing Maine 2% (bau_fia_matched) runs, no new compute (20 Dec 2026)
Source: Cardinal /fs/scratch/PUOM0008/crsfaaron/mmframe/h2pct_20261218/out_{osm,acd141,acd143}/scenarios/scenario_removals.csv, 3565 stands, 2025 to 2075, 10 five-year periods, stands_ok 3565 all periods.
S2 realization (last period / first period removals; accept 0.5 to 1.5): OSM 1.24 (5.06 to 6.25 Tg/yr) PASS; ACD 14.1 0.92 (4.93 to 4.56) PASS; ACD 14.3 1.24 (5.04 to 6.27) PASS.
Stock change per yr, first to last period (Tg dry biomass/yr), harvest vs no harvest: OSM +7.2 to +3.0 vs +12.3 to +7.6; ACD 14.1 +2.2 to -1.5 vs +7.1 to +0.9; ACD 14.3 +5.9 to +4.8 vs +10.9 to +9.1. Direction of the harvest effect is correct in all three; ACD 14.1 turns to net loss at the end of the horizon under harvest.
S1 (rate sweep), S3 to S5 for these engines: not run (each Maine run is 48 cpus, 160 GB, up to 3 h on Cardinal).
ACD 14.4 adapter scoping (Aaron chose to build, 20 Dec): the x144m4e arm is not a plain AcadianGY.R switch set. It runs through the FVS bridge (bridge_silc3_esi.R) with env switches V_TREEMORT=1 V_LREF=ln5 V_SDICAP=1 V_CR=1 V_DGE=1 V_DHTD=1, the x142 multiplier file x142_gseq_noG.csv (applied by the bridge around AcadianGYOneStand), per-stand ACD_SDIMAX_BRMS, ACD_ECO_L3 and ACD_ESI maps, and ingrowth through the 14.4 ops. A tree-list adapter needs those reproduced in a chunk runner (as acd143_state_chunk.R does for 14.3) with a no-harvest parity test against bridge output on the same stands before any harvest run. Not built yet.

## 20 Dec 2026: ACD 14.4 tree-list adapter (a2_acd144, Cardinal)
Built from the acd143 harness. Engine x144m4e AcadianGY.R md5 a6a8a72efa8e9594fdda54eded5d0c08. Chunk runner switches reproduce the Riverwood bridge arm (treemort.v143 lref ln5, sdimax cap, CR acd143, dg v143e, dht v143d, v144 mortality and beech sprout on, v144 ingrowth off, x142 gseq_noG fold 0 survival S3). Per stand SDImax and L3 pass by env ACD_SDIMAX_BRMS and ACD_ECO_L3 (this engine file has no make_ops arguments for them). Bit parity with the bridge is NOT testable (bridge runs on restricted Seven Islands keys); parity is by switch reproduction only.
No harvest pilot (job 18119984, 60 stands): 0 failures, esi 100%, sdimax 100%, eco 98.3%. Year 0 to 10 ag_live 762.4 to 897.2 Tg (+17.7%) against ACD 14.3 pilot 873.5 (+14.6%) on the same year 0 base. Judged sane (within 3 points of 14.3 growth); not a validation.
Full 2% area run launched: job acd144_bau2pct, 48 CPUs, 160 GB, 3 h (about 144 core h of OSC budget). Results pending: S2 last over first period, accept 0.5 to 1.5.

## 20 Dec 2026: ACD 14.4 (x144m4e) 2% area harvest run result (Cardinal job 18120265, tag acd144_bau2pct, 85 min wall)
Completed rc 0; stands_ok 3565 of 3565; 179 of 179 chunk audit files; no failure rows in the pilot. Scenario bau_fia_matched (2% of forest area, KR 1) removals Tg dry biomass yr-1 first to last period: 4.438 (2025 to 2030) to 5.970 (2070 to 2075). S2 last over first = 1.345, accept 0.5 to 1.5: PASS (ACD 14.1 0.92, ACD 14.3 1.24, OSM 1.24). Stock change per year first to last period, harvest vs no harvest, Tg dry biomass yr-1: +7.3 to +6.9 vs +11.8 to +10.6 (ACD 14.3: +5.9 to +4.8 vs +10.9 to +9.1). Harvest lowers the stock gain in both periods, as expected; 14.4 retains a larger gain under harvest than 14.3.
Limits: S2 only, from one run; S1, S3 to S5 for 14.4 not run. Switch parity with the bridge arm, not output parity. The engine_meta label still reads 14.3 switches (carried from the template; the run used the 14.4 chunk runner, md5 46dfd6af).
Pinned md5s: AcadianGY.R a6a8a72e, chunk 46dfd6af, run_treelist144.py 2c0753d6, acd_engine.py 5dbdd0d2.

## Plan update 20 Dec 16:00 ET: remaining battery = CEM S1 to S5 Maine post-fix (waits on cores), CBM gated ME S4 S5, 14.4 S1 S3 to S5 (Cardinal, costly, needs Aaron's yes on budget), LANDIS capped, FVS NE, yield curves Y1 to Y4. Items with no harvest driver stay NOT RUNNABLE AS IS.
