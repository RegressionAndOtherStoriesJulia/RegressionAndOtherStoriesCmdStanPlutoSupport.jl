using RegressionAndOtherStoriesCmdStanPlutoSupport
using Test

@testset "RegressionAndOtherStoriesCmdStanPlutoSupport" begin
    @test isfile(ros_datadir("ElectionsEconomy", "hibbs.csv"))
    @test isfile(arm_datadir("radon", "radon.csv"))
    for f in (:posterior_df, :fit_summary, :model_summary, :summary_value, :jitter,
              :stan, :StanModel, :Sample, :categorical, :Date)
        @test isdefined(RegressionAndOtherStoriesCmdStanPlutoSupport, f)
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
