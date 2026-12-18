# RegressionAndOtherStoriesCmdStanPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/actions/workflows/CI.yml)
[![Docs](https://img.shields.io/badge/docs-dev-blue.svg)](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/dev/)
[![Coverage](https://codecov.io/gh/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl)

The support package of the [RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl) notebooks, which work through *Regression and Other Stories* (ROS) and Gelman and Hill's *Data Analysis Using Regression and Multilevel/Hierarchical Models* (ARM) with Stan, through [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl), and [Pluto](https://plutojl.org). It is a thin wrapper: one `using` loads [RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl) v2, the shared base of the three notebook projects (the datasets via `ros_datadir` and `arm_datadir`, summaries, model comparison, the plotting extension and the methods for Stan results), and CmdStan.jl.

## Usage

To work through the book, you don't install this package yourself: use the [RegressionAndOtherStoriesCmdStanPluto.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl) notebooks. Their project depends on this package, so installing the notebook project (`Pkg.instantiate()`) installs it, together with RegressionAndOtherStories.jl and CmdStan.jl, and each notebook loads it with one `using` line. [Running the notebooks](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/#Running-the-notebooks) shows the steps.

The [RegressionAndOtherStories.jl documentation](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/) describes the three notebook projects and how the packages fit together.

## Installation (for updates or maintenance)

Add the package yourself only to work on it, or to use its functions outside the notebooks:

```julia
julia> using Pkg
julia> Pkg.add("RegressionAndOtherStoriesCmdStanPlutoSupport")
```

Julia 1.11 or later. Sampling needs a [CmdStan](https://mc-stan.org/docs/cmdstan-guide/installation.html) installation (≥ 2.40), with the environment variable `CMDSTAN` set to its folder; see the CmdStan.jl README.

## Documentation

The [documentation](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/dev/) has:

* [Contents](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/dev/contents/): what `using RegressionAndOtherStoriesCmdStanPlutoSupport` loads, the datasets, and what replaces StanSample.jl's functions;
* [Example](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/dev/example/): the election regression of ROS chapter 7 with Stan;
* [Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/dev/functions/): `cmdstan_info`; the re-exported functions are documented with RegressionAndOtherStories.jl.

## Versions

### Version 0.3.3

1. Added `cmdstan_info()`: the package versions and the CmdStan installation in use, e.g. for a bug report.

### Version 0.3.2

1. Documentation: a [docs site](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/stable/) with the contents, the datasets, coming from StanSample.jl and an example; the README is a summary. The code is unchanged.

### Version 0.3.1

1. Allows MetaGraphs 0.9.

### Version 0.3.0

1. A thin wrapper around RegressionAndOtherStories.jl v2 and CmdStan.jl. The datasets and the data scripts moved to RegressionAndOtherStories.jl; so do the functions.
2. Removed, as no notebook uses them: `ros_path`, `ros_data`, `lin`, `hpdi`, `PI`, `simulate`, `compare_models`, `pairplot`, `plot_model_coef`, `errorbars_mean`, `errorbars_draws`, `zscore_transform`, `nested_column_to_array`, the constant `ROS`, and the `Requires` code.

### Version 0.2.0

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

### Version 0.1.0

1. Initial version, using CmdStan.jl 7 instead of StanSample.jl.

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with RegressionAndOtherStories.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
