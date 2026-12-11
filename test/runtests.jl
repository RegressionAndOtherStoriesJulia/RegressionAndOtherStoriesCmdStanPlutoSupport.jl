using RegressionAndOtherStoriesCmdStanPlutoSupport
using Test

if haskey(ENV, "CMDSTAN")
    include(joinpath(@__DIR__, "test_hibbs.jl"))
    include(joinpath(@__DIR__, "test_model_summary.jl"))
else
    @info "CMDSTAN not set: skipping the CmdStan.jl tests"
end
include(joinpath(@__DIR__, "test_errorbars.jl"))
include(joinpath(@__DIR__, "test_trankplot.jl"))
include(joinpath(@__DIR__, "test_pc_issue.jl"))
include(joinpath(@__DIR__, "test_PC_and_FCI.jl"))
