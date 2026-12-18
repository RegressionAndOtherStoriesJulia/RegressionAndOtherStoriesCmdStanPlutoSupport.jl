# Contents

`using RegressionAndOtherStoriesCmdStanPlutoSupport` loads:

* Data (RegressionAndOtherStories.jl): `ros_datadir` and `arm_datadir`; see [Datasets](@ref). Also `jitter`.
* Stan results (RegressionAndOtherStories.jl's CmdStan extension, active because CmdStan.jl is loaded): `posterior_df` (with `nested = true` for one column per program variable), `fit_summary`, `distr`, `loglik`.
* General functions (RegressionAndOtherStories.jl, see its [Functions](https://regressionandotherstoriesjulia.github.io/RegressionAndOtherStories.jl/dev/functions/) page): `model_summary`, `summary_value`, `link`, `lppd`, `waic`, `psisloo`, `pk_qualify`, `compare_posteriors`, `scale_df_cols!`, `getellipsepoints`, `notebook_layout`, `default_figure_resolution`, the Stan-style log mass functions, and, with Makie loaded, `trankplot` and `plot_chains`.
* `cmdstan_info()`: the versions of RegressionAndOtherStories.jl, CmdStan.jl and this package, and the CmdStan installation in use (path and version), e.g. for a bug report.
* Re-exported: CmdStan.jl, CSV, DataFrames, Distributions, StatsBase, Statistics, Random, LinearAlgebra,
  NamedArrays, KernelDensity, LaTeXStrings, Graphs, and the packages the notebooks used through earlier versions
  (CategoricalArrays, Dates, DataStructures, NamedTupleTools, OrderedCollections, DelimitedFiles, Unicode, MetaGraphs).

CmdStan.jl and Distributions.jl both export `Laplace`, so write `CmdStan.Laplace` or `Distributions.Laplace`.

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

`fit_summary` uses CmdStan's column names, such as `Mean` and `StdDev`.
