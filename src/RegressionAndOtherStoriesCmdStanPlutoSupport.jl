"""
    RegressionAndOtherStoriesCmdStanPlutoSupport

The environment of the RegressionAndOtherStoriesCmdStanPluto notebooks: one
`using` that loads RegressionAndOtherStories.jl (the datasets and the shared
functions) and CmdStan.jl. Loading CmdStan
activates the methods for Stan results (`posterior_df`, `fit_summary`, `distr`,
`loglik`).

It also re-exports the packages the notebooks have used from earlier versions
(CategoricalArrays, Dates, DataStructures, …), so their `using` cells need no
change.
"""
module RegressionAndOtherStoriesCmdStanPlutoSupport

using Reexport

@reexport using RegressionAndOtherStories
@reexport using CmdStan
@reexport using CategoricalArrays, DelimitedFiles, Unicode, OrderedCollections
@reexport using DataStructures, NamedTupleTools, Dates, MetaGraphs

"""
    cmdstan_info()

The versions of RegressionAndOtherStories.jl, CmdStan.jl and this package, and the
CmdStan installation CmdStan.jl uses, as a NamedTuple; e.g. for a bug report.

`cmdstan_home` and `cmdstan_version` are `nothing` when no CmdStan installation
is set (see `cmdstan_home()` of CmdStan.jl).

```julia
julia> cmdstan_info()
(regressionandotherstories = v"2.0.1", cmdstan_jl = v"7.0.3", support = v"0.3.3",
 cmdstan_home = "/Users/me/cmdstan-2.40.0", cmdstan_version = v"2.40.0")
```
"""
function cmdstan_info()
    home = try cmdstan_home() catch; nothing end
    (regressionandotherstories = pkgversion(RegressionAndOtherStories),
     cmdstan_jl = pkgversion(CmdStan),
     support = pkgversion(@__MODULE__),
     cmdstan_home = home,
     cmdstan_version = isnothing(home) ? nothing : cmdstan_version(home))
end

export cmdstan_info

end # module
