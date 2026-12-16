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

end # module
