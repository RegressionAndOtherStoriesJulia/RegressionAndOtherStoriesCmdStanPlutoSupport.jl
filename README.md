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

The changes in each version are listed in [NEWS.md](NEWS.md).

## License

The code in this package is released under the [MIT License](LICENSE.md). The datasets come with RegressionAndOtherStories.jl and remain under the terms of their original sources.

## Questions and issues

Please open an [issue](https://github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl/issues) for problems or questions. Pull requests are welcome.
