# RegressionAndOtherStoriesCmdStanPlutoSupport.jl

[![CI](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/actions/workflows/CI.yml)

The package the
[RegressionAndOtherStoriesCmdStanPluto](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPluto.jl)
notebooks load. They work through examples from *Regression and Other Stories* (ROS) and
*Data Analysis Using Regression and Multilevel/Hierarchical Models* (ARM) using Stan (through CmdStan.jl) and Pluto.

From v0.3 this package is a thin wrapper: one `using` that loads
[RegressionAndOtherStories.jl](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStories.jl) v2
(the datasets, and through it the functions of
[StatisticalRethinking.jl](https://github.com/StatisticalRethinkingJulia/StatisticalRethinking.jl) v6) and
CmdStan.jl. Before v0.3 it held its own copy of those functions and datasets.

## Installation

```julia
julia> using Pkg
julia> Pkg.add("RegressionAndOtherStoriesCmdStanPlutoSupport")
```

This package needs Julia 1.11 or later. Sampling also needs a CmdStan installation (≥ 2.40); see the [CmdStan.jl](https://github.com/StanJulia/CmdStan.jl) README.

## Contents

`using RegressionAndOtherStoriesCmdStanPlutoSupport` loads:

* Data (RegressionAndOtherStories.jl): `ros_datadir` and `arm_datadir`; see [Datasets](#datasets). Also `jitter`.
* Stan results (StatisticalRethinking.jl's CmdStan extension, active because CmdStan.jl is loaded): `posterior_df` (with `nested = true` for one column per program variable), `fit_summary`, `distr`, `loglik`.
* General functions (StatisticalRethinking.jl): `model_summary`, `summary_value`, `hpdi`, `PI`, `link`, `simulate`, `lppd`, `waic`, `psisloo`, `pk_qualify`, `compare_models`, `scale_df_cols!`, `default_figure_resolution`, and, with Makie loaded, `trankplot`, `plot_chains`, `pairplot`, `plot_model_coef`, `getellipsepoints`.
* Re-exported: CmdStan.jl, CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity, LaTeXStrings, Graphs, and the packages the notebooks used through earlier versions
  (CategoricalArrays, Dates, DataStructures, NamedTupleTools, OrderedCollections, DelimitedFiles, Unicode, MetaGraphs).

CmdStan.jl and Distributions.jl both export `Laplace`, so write `CmdStan.Laplace` or `Distributions.Laplace`.

## Usage

```julia
using CairoMakie
using RegressionAndOtherStoriesCmdStanPlutoSupport     # also loads CmdStan.jl

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

m = StanModel("hibbs", """
data {
  int<lower=1> N;
  vector[N] growth;
  vector[N] vote;
}
parameters {
  real a;
  real b;
  real<lower=0> sigma;
}
model {
  vote ~ normal(a + b * growth, sigma);
}
""")

fit = stan(m, Sample(); data=(N=nrow(hibbs), growth=hibbs.growth, vote=hibbs.vote))

post = posterior_df(fit)                            # draws as a DataFrame
ms = model_summary(post, [:a, :b, :sigma])
summary_value(ms, :b, :mean)

trankplot(post, "b")
```

## Datasets

The datasets are `.csv` files in RegressionAndOtherStories.jl's `data` directory: `ros_datadir("HDI", "hdi.csv")` is the path
to `data/ROS/HDI/hdi.csv`, and `arm_datadir` does the same for `data/ARM`. Only the files the notebooks read are included.

Some were converted from the files in the R package [ROS-Examples](https://github.com/avehtari/ROS-Examples); RegressionAndOtherStories.jl's
`scripts` directory shows how.

## Coming from StanSample.jl

| Instead of (StanSample.jl) | Use |
|---|---|
| `m = SampleModel("hibbs", src)` | `m = StanModel("hibbs", src)` |
| `rc = stan_sample(m; data)`, `success(rc)` | `fit = stan(m, Sample(); data)` (throws an error on failure) |
| `read_samples(m, :dataframe)` | `posterior_df(fit)` |
| `read_samples(m, :nesteddataframe)` | `posterior_df(fit; nested=true)` |
| `describe(m, [:a, :b])`, `read_summary(m)` | `fit_summary(fit, [:a, :b])`, `fit_summary(fit)` |
| `ms[:a, :mean]` | `summary_value(ms, :a, :mean)` |
| `qm.distr` of a quadratic approximation | `distr(quap(m; data, init))` |
| `plot_model_coef([m1, m2], pars)` | `plot_model_coef([fit1, fit2], pars)` |

`fit_summary` uses CmdStan's column names, such as `Mean` and `StdDev`.

## Issues, comments and questions

Please file issues, comments and questions
[here](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/issues).
Pull requests are also welcome.

## Versions

### Version 0.3.0

1. A thin wrapper around RegressionAndOtherStories.jl v2 and CmdStan.jl. The datasets and the data scripts moved to RegressionAndOtherStories.jl; the functions come from StatisticalRethinking.jl v6, through RegressionAndOtherStories.jl.
2. Removed, as no notebook uses them: `ros_path`, `ros_data`, `lin`, `errorbars_mean`, `errorbars_draws`, `zscore_transform`, `nested_column_to_array`, the constant `ROS`, and the `Requires` code.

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

## References

Of course this package is focused on:

0. [Gelman, Hill, Vehtari: Regression and Other Stories](https://www.cambridge.org/highereducation/books/regression-and-other-stories/DD20DD6C9057118581076E54E40C372C#overview)

which in a sense is a major update to item 3. below.

There is no shortage of other good books on Bayesian statistics. A few of my favorites are:

1. Bolstad: Introduction to Bayesian statistics

2. Bolstad: Understanding Computational Bayesian Statistics

3. [Gelman, Hill: Data Analysis Using Regression and Multilevel/Hierarchical Models](http://www.stat.columbia.edu/~gelman/arm/)

4. [McElreath: Statistical Rethinking](http://xcelab.net/rm/statistical-rethinking/)

5. [Kruschke: Doing Bayesian Data Analysis](https://sites.google.com/site/doingbayesiandataanalysis/what-s-new-in-2nd-ed)

6. [Lee, Wagenmakers: Bayesian Cognitive Modeling](https://www.cambridge.org/us/academic/subjects/psychology/psychology-research-methods-and-statistics/bayesian-cognitive-modeling-practical-course?format=PB&isbn=9781107603578)

7. [Betancourt: A Conceptual Introduction to Hamiltonian Monte Carlo](https://arxiv.org/abs/1701.02434)

8. [Gelman, Carlin, and others: Bayesian Data Analysis](http://www.stat.columbia.edu/~gelman/book/)

9. [Pearl, Glymour, Jewell: Causal Inference in Statistics: A Primer](https://www.wiley.com/en-us/Causal+Inference+in+Statistics%3A+A+Primer-p-9781119186847)

10. [Pearl, Judea and MacKenzie, Dana: The Book of Why](https://www.basicbooks.com/titles/judea-pearl/the-book-of-why/9780465097616/)

11. [Scott Cunningham: Causal Inference - the mixtapes](https://mixtape.scunning.com)

A good book to understand most of the Julia constructs used in this book is:

12. [Bogumił Kamiński: Julia for Data Analysis](https://www.manning.com/books/julia-for-data-analysis).

