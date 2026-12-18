using RegressionAndOtherStoriesCmdStanPlutoSupport
using Test

@testset "RegressionAndOtherStoriesCmdStanPlutoSupport" begin
    @test isfile(ros_datadir("ElectionsEconomy", "hibbs.csv"))
    @test isfile(arm_datadir("radon", "radon.csv"))
    for f in (:posterior_df, :fit_summary, :model_summary, :summary_value, :jitter,
              :stan, :StanModel, :Sample, :categorical, :Date)
        @test isdefined(RegressionAndOtherStoriesCmdStanPlutoSupport, f)
    end

    @testset "cmdstan_info" begin
        info = cmdstan_info()
        @test info.regressionandotherstories >= v"2"
        @test info.cmdstan_jl >= v"7"
        @test info.support isa VersionNumber
        if haskey(ENV, "CMDSTAN")
            @test info.cmdstan_home == ENV["CMDSTAN"]
            @test info.cmdstan_version isa VersionNumber
        end
        # Without any CmdStan location set
        withenv("CMDSTAN" => nothing, "JULIA_CMDSTAN_HOME" => nothing, "CMDSTAN_HOME" => nothing) do
            if CmdStan._CMDSTAN_HOME[] == ""
                @test cmdstan_info().cmdstan_home === nothing
                @test cmdstan_info().cmdstan_version === nothing
            end
        end
    end

    if haskey(ENV, "CMDSTAN")
        hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)
        m = StanModel("hibbs", "
            data { int N; vector[N] growth; vector[N] vote; }
            parameters { real a; real b; real<lower=0> sigma; }
            model { vote ~ normal(a + b * growth, sigma); }")
        fit = stan(m, Sample(); data = (N = nrow(hibbs), growth = hibbs.growth, vote = hibbs.vote), seed = 1)
        post = posterior_df(fit)
        @test names(post) == ["a", "b", "sigma"]
        @test mean(post.b) ≈ 3.0 atol = 0.3
        @test names(posterior_df(fit; nested = true)) == ["a", "b", "sigma"]
        @test fit_summary(fit, [:b]).name == ["b"]
        ms = model_summary(post, [:a, :b, :sigma])
        @test summary_value(ms, :b, :mean) ≈ mean(post.b) atol = 0.01
    end
end
