using RegressionAndOtherStoriesCmdStanPlutoSupport, Documenter

makedocs(
    sitename = "RegressionAndOtherStoriesCmdStanPlutoSupport.jl",
    authors = "Rob Goedman and contributors.",
    modules = [RegressionAndOtherStoriesCmdStanPlutoSupport],
    checkdocs = :exports,
    repo = Remotes.GitHub("RegressionAndOtherStoriesJulia", "RegressionAndOtherStoriesCmdStanPlutoSupport.jl"),
    format = Documenter.HTML(prettyurls = haskey(ENV, "GITHUB_ACTIONS"), edit_link = "main"),
    pages = ["Home" => "index.md", "Contents" => "contents.md", "Example" => "example.md",
        "Functions" => "functions.md"],
)

deploydocs(
    repo = "github.com/RegressionAndOtherStoriesJulia/RegressionAndOtherStoriesCmdStanPlutoSupport.jl.git",
    devbranch = "main",
    push_preview = true,
)
