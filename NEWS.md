# RegressionAndOtherStoriesCmdStanPlutoSupport.jl: versions

## Version 0.4.0

1. Breaking: uses RegressionAndOtherStories.jl v3, which no longer has `arm_datadir` and the datasets of Gelman and Hill's ARM book. They are in [ARMModeling.jl](https://github.com/ARMModelingJulia/ARMModeling.jl). The code of this package is unchanged.

## Version 0.3.3

1. Added `cmdstan_info()`: the package versions and the CmdStan installation in use, e.g. for a bug report.

## Version 0.3.2

1. Documentation: a [docs site](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/stable/) with the contents, the datasets, coming from StanSample.jl and an example; the README is a summary. The code is unchanged.

## Version 0.3.1

1. Allows MetaGraphs 0.9.

## Version 0.3.0

1. A thin wrapper around RegressionAndOtherStories.jl v2 and CmdStan.jl. The datasets and the data scripts moved to RegressionAndOtherStories.jl; so do the functions.
2. Removed, as no notebook uses them: `ros_path`, `ros_data`, `lin`, `hpdi`, `PI`, `simulate`, `compare_models`, `pairplot`, `plot_model_coef`, `errorbars_mean`, `errorbars_draws`, `zscore_transform`, `nested_column_to_array`, the constant `ROS`, and the `Requires` code.

## Version 0.2.0

1. Removed `armm_datadir` (there are no ARMM datasets).
2. Removed the notebook reset functions `reset_notebook!` and `reset_selected_notebooks_in_notebooks_df!`.
3. `healthdata.csv` now matches the data in ROS-Examples: the most recent values, and "Slovakia" instead of "Slovak Republic".
4. Added the data for figures 2.10 to 2.12 of ROS: `Congress/congress_swings.csv` and
   `AgePeriodCohort/white_nonhisp_death_rates_by_sex.csv` (made by `scripts/congress.jl` and `scripts/deathrates.jl`).
5. Added the co-op election data of ROS section 4.6: `Coop/coop.csv` (made by `scripts/coop.jl`).
6. Added the congressional election data of ROS section 10.6: `Congress/congress.csv` (copied unchanged from ROS-Examples).
7. Added the data for chapter 11 of ROS: `Introclass/gradesW4315.csv`, `Newcomb/newcomb.csv` and
   `Unemployment/unemp.csv` (made by `scripts/ch11data.jl`).
8. Added the data for chapter 12 of ROS: `Mesquite/mesquite.csv`, `Student/student-merged.csv` and
   `Gay/gay_by_age.csv`, support for same-sex marriage by age (made by `scripts/ch12data.jl`).
9. Added the arsenic wells data of ROS section 13.7: `Arsenic/wells.csv` and `Arsenic/well_locations.csv`
   (made by `scripts/ch13data.jl`).
10. Added the data for chapter 15 of ROS: `Roaches/roaches.csv` and the storable votes games
    `Storable/2playergames.csv`, `Storable/3playergames.csv` and `Storable/6playergames.csv`
    (copied by `scripts/ch15data.jl`).
11. Added the data for chapter 17 of ROS: `Poststrat/poll.csv` and `Imputation/SIS.csv`
    (copied by `scripts/ch17data.jl`).
12. Added the data for chapter 19 of ROS: `Incentives/incentives.csv` (copied by `scripts/ch19data.jl`).
13. Added the data for chapter 20 of ROS: `Childcare/cc2.csv` (copied by `scripts/ch20data.jl`).
14. Added the data for chapter 21 of ROS: `Sesame/sesame.csv` and `ChileSchools/chile.csv`
    (copied by `scripts/ch21data.jl`).
15. Added the data for chapter 22 of ROS: `Golf/golf.txt` (copied unchanged) and
    `Gay/gay_know_by_age.csv`, whether respondents know someone gay, by age (both made by
    `scripts/ch22data.jl`).

## Version 0.1.0

1. Initial version, using CmdStan.jl 7 instead of StanSample.jl.
