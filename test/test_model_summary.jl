using CairoMakie
using RegressionAndOtherStoriesCmdStanPlutoSupport
using Test

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

stan1_1 = "
functions {
}
data {
	int<lower=1> N;      // total number of observations
	vector[N] growth;    // Independent variable: growth
	vector[N] vote;      // Dependent variable: votes 
}
parameters {
	real b;              // Coefficient independent variable
	real a;              // Intercept
	real<lower=0> sigma; // dispersion parameter
}
model {
	vector[N] mu;
	mu = a + b * growth;

	// priors including constants
	a ~ normal(50, 20);
	b ~ normal(2, 10);
  	sigma ~ exponential(1);

	// likelihood including constants
	vote ~ normal(mu, sigma);
}";


data = (N=16, vote=hibbs.vote, growth=hibbs.growth)
m1_1s = StanModel("hibbs", stan1_1)
fit1_1s = stan(m1_1s, Sample(); data, seed=1)
post1_1s = posterior_df(fit1_1s)

ms1_1_1 = model_summary(post1_1s, [:a, :b, :sigma])
ms1_1_2 = model_summary(post1_1s, ["a", "b", "sigma"])

@testset "model_summary" begin
    @test summary_value(ms1_1_1, :b, :mad_sd) ≈ 0.66 atol=0.1
    @test summary_value(ms1_1_2, :b, :mad_sd) ≈ 0.66 atol=0.1

    @test summary_value(ms1_1_1, "b", "mad_sd") ≈ 0.66 atol=0.1
    @test summary_value(ms1_1_2, "b", "mad_sd") ≈ 0.66 atol=0.1
end

ss1_1 = fit_summary(fit1_1s, ["a", "b", "sigma"])
ss1_2 = fit_summary(fit1_1s)

@testset "fit_summary" begin
    @test Set(ss1_1.name) == Set(["a", "b", "sigma"])
    @test summary_value(ss1_1, :a, :Mean) ≈ 46.25 atol=1
    @test summary_value(ss1_1, :b, :StdDev) ≈ 0.69 atol=0.1

    @test summary_value(ss1_1, "a", "Mean") ≈ 46.25 atol=1
    @test summary_value(ss1_1, "b", "50%") ≈ 3.07 atol=0.1

    @test nrow(ss1_2) > 3
    @test summary_value(ss1_2, "b", "Mean") ≈ 3.03 atol=0.1
    @test summary_value(ss1_2, "b", "StdDev") ≈ 0.69 atol=0.1
end

@testset "plot_model_coef" begin
    s, f = plot_model_coef([fit1_1s, fit1_1s], [:a, :b])
    @test f isa Figure
    @test s[1].a.mean ≈ mean(post1_1s.a)
end
