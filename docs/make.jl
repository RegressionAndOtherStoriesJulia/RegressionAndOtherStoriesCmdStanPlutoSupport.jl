using Documenter, RegressionAndOtherStoriesCmdStanPlutoSupport

makedocs(
    modules = [RegressionAndOtherStoriesCmdStanPlutoSupport],
    format = Documenter.HTML(; prettyurls = get(ENV, "CI", nothing) == "true"),
    authors = "Rob J Goedman",
    sitename = "RegressionAndOtherStoriesCmdStanPlutoSupport.jl",
    pages = Any["index.md"]
    # strict = true,
    # clean = true,
    # checkdocs = :exports,
)

deploydocs(
    repo = "github.com/goedman/RegressionAndOtherStoriesCmdStanPlutoSupport.jl.git",
    push_preview = true
)
