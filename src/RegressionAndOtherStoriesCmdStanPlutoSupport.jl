module RegressionAndOtherStoriesCmdStanPlutoSupport

const ROS = RegressionAndOtherStoriesCmdStanPlutoSupport

using Reexport

# Compatibility with the new "Package Extensions" (https://github.com/JuliaLang/julia/pull/47695)
const EXTENSIONS_SUPPORTED = isdefined(Base, :get_extension)

if !EXTENSIONS_SUPPORTED
    using Requires: @require
end

function __init__()
    @static if !EXTENSIONS_SUPPORTED
        @require Makie="ee78f7c6-11fb-53f2-987a-cfe4a2b5a57a" include("../ext/MakieExt.jl")
        @require CausalInference="8e462317-f959-576b-b3c1-403f26cec956"  include("../ext/CausalInferenceExt.jl")
        @require GraphViz="f526b714-d49f-11e8-06ff-31ed36ee7ee0" include("../ext/GraphVizExt.jl")
    end
end

@reexport using CSV, DelimitedFiles, Unicode, Graphs, OrderedCollections
@reexport using DataFrames, CategoricalArrays
@reexport using NamedArrays, DataStructures, NamedTupleTools
@reexport using Random, Distributions, StatsBase, Statistics
@reexport using KernelDensity, LinearAlgebra, LaTeXStrings, Dates
@reexport using Graphs, MetaGraphs
@reexport using CmdStan

using PSIS: PSIS
using StatsFuns: logsumexp
using DocStringExtensions: FIELDS, SIGNATURES, TYPEDEF

# Direct access to the R repository "ROS-Examples"

"""
    ros_path(dataset = missing; env_var = "JULIA_ROS_HOME")

Base part of the path to datafiles in the R package ROS-Examples.
Return "" if `env_var` is not present in ENV.

## Positional argument
```julia
* `dataset::Union{AbstractString, Missing}` # Path to data in ROS-Examples
```

### Keyword arguments
```julia
* `env_var = "JULIA_ROS_HOME"` # Environment variable name
```

### Returns
```julia
* `path::AbstractString` # Path or "".
```

# Extended help

Examples:
```julia
ros_path()
ros_path("HDI")
```
"""
function ros_path(dataset::Union{AbstractString, Missing} = missing;
    env_var="JULIA_ROS_HOME")

    if haskey(ENV, env_var)
        ros_src_path = ENV["JULIA_ROS_HOME"]
    else
        @warn "JULIA_ROS_HOME environment variable not defined."
        return ""
    end
    if ismissing(dataset)
        normpath(ros_src_path)
    else
        normpath(joinpath(ros_src_path, dataset))
    end
end

"""
    ros_data(dataset, parts...; env_var = "JULIA_ROS_HOME")

Construct the path to a datafile in the R package ROS-Examples.
Return "" if `env_var` is not present in ENV.

## Positional argument
```julia
* `dataset::AbstractString`
* `parts::Vector{AbstractString}` # Path to the file in the dataset's `data` folder
```

### Keyword arguments
```julia
* `env_var = "JULIA_ROS_HOME"` # Environment variable name
```

### Returns
```julia
* `path::AbstractString` # Path or "".
```

# Extended help

Examples:
```julia
ros_data()
ros_data("HDI", "hdi.dat")
```
"""
function ros_data(dataset, parts...; env_var="JULIA_ROS_HOME") 
   if haskey(ENV, env_var)
        ros_src_path = ENV["JULIA_ROS_HOME"]
    else
        @warn "JULIA_ROS_HOME environment variable not defined."
        return ""
    end
    normpath(joinpath(ros_path(dataset), "data", parts...))
end

"""
    default_figure_resolution

The default figure size, `(1100, 600)`, used by the plotting functions:
`Figure(; size = default_figure_resolution)`.
"""
default_figure_resolution =  (1100, 600);

# Access RegressionAndOtherStoriesCmdStanPlutoSupport.jl ROS data files (.csv) using ros_datadir()
"""
    ros_datadir(parts...)

Path to a ROS dataset in this package: `ros_datadir("HDI", "hdi.csv")` is
`data/ROS/HDI/hdi.csv`. Without arguments, the path to `data/ROS`.

See also `arm_datadir`.

# Example

To read a dataset as a DataFrame:
```julia
hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)
```

"""
function ros_datadir(parts...)
    normpath(@__DIR__, "..", "data", "ROS", parts...)
end

"""
    arm_datadir(parts...)

Path to an ARM dataset in this package: `arm_datadir("radon", "radon.csv")` is
`data/ARM/radon/radon.csv`. Without arguments, the path to `data/ARM`.

# Example

```julia
radon = CSV.read(arm_datadir("radon", "radon.csv"), DataFrame)
```
"""
function arm_datadir(parts...)
    normpath(@__DIR__, "..", "data", "ARM", parts...)
end

"""
    armm_datadir(parts...)

Path to an ARMM dataset in this package, under `data/ARMM`. There are no ARMM
datasets yet.
"""
function armm_datadir(parts...)
    normpath(@__DIR__, "..", "data", "ARMM", parts...)
end

include("Utilities/bin_vector.jl")
include("Utilities/rank_vector.jl")
include("General/link.jl")
include("General/jitter.jl")
include("General/modelsummary.jl")
include("General/nested_columns.jl")
include("General/errorbars.jl")
include("General/hpdi.jl")
include("General/logprob.jl")
include("General/PI.jl")
include("General/estimparam.jl")
include("General/lin.jl")
include("General/meanlowerupper.jl")
include("General/zscore_transform.jl")
include("General/simulate.jl")
include("General/scale_df_cols.jl")
include("General/lppd.jl")
include("General/psis.jl")
include("PlottingSupport/plot_model_coef.jl")
include("PlottingSupport/trankplot.jl")
include("PlottingSupport/cov_ellipse.jl")
include("PlottingSupport/plot_chains.jl")
include("Stan/results.jl")
include("PlottingSupport/pairplot.jl")
include("Stan/plotting.jl")
include("CausalInferenceSupport/extension_functions.jl")
include("GraphVizSupport/extension_functions.jl")
include("Maintenance/reset_notebooks.jl")

export
    ros_path,
    ros_data,
    default_figure_resolution,
    ROS,
    ros_datadir,
    arm_datadir,
    armm_datadir,
    posterior_df,
    fit_summary,
    summary_value,
    distr

end # module
