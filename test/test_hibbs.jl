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

data1_1s = (N=16, vote=hibbs.vote, growth=hibbs.growth);

m1_1s = StanModel("hibbs", stan1_1)
fit1_1s = stan(m1_1s, Sample(); data=data1_1s, seed=1)
post1_1s = posterior_df(fit1_1s)

@testset "test_hibbs.jl" begin
    @test names(post1_1s) == ["b", "a", "sigma"]
    @test nrow(post1_1s) == 4000
    @test mean(post1_1s.b) ≈ 3.0 atol = 0.1
    @test mean(post1_1s.a) ≈ 46.3 atol = 1.0
    @test mean(post1_1s.sigma) ≈ 3.6 atol = 0.2

    # Quadratic approximation
    q1_1s = quap(m1_1s; data=data1_1s, init=(b=3.0, a=46.0, sigma=3.5), seed=1)
    @test distr(q1_1s) isa MvNormal && length(distr(q1_1s)) == 3
    @test names(posterior_df(q1_1s)) == ["b", "a", "sigma"]
end

m_nested = StanModel("nested", "
data { int N; vector[N] y; }
parameters { vector[2] a; real<lower=0> sigma; }
model { a ~ normal(0, 1); sigma ~ exponential(1); y ~ normal(a[1], sigma); }
generated quantities {
    matrix[2, 3] m = rep_matrix(a[1], 2, 3);
    vector[N] log_lik;
    for (n in 1:N) log_lik[n] = normal_lpdf(y[n] | a[1], sigma);
}")
Random.seed!(1)
fit_nested = stan(m_nested, Sample(); data=(N=20, y=randn(20)), seed=1)

@testset "posterior_df(; nested=true)" begin
    flat = posterior_df(fit_nested)
    nested = posterior_df(fit_nested; nested=true)
    @test names(nested) == ["a", "sigma", "m", "log_lik"]
    @test nrow(nested) == nrow(flat) == 4000
    @test nested.sigma == flat.sigma
    @test nested.a[7] == [flat[7, "a.1"], flat[7, "a.2"]]
    @test mean(nested.a) ≈ [mean(flat[:, "a.1"]), mean(flat[:, "a.2"])]
    @test size(nested.m[1]) == (2, 3)
    @test nested_column_to_array(nested, :a) ≈ Matrix(flat[:, ["a.1", "a.2"]])

    log_lik = nested_column_to_array(nested, :log_lik)
    @test size(log_lik) == (4000, 20)
    loo, loos, pk = psisloo(log_lik)
    @test loo ≈ sum(loos) && length(pk) == 20
    @test -2loo ≈ waic(log_lik).WAIC atol = 1
    @test sum(pk_qualify(pk)) == 20
end
