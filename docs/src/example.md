# Example

The election regression of ROS chapter 7, sampled with Stan:

```julia
using CairoMakie
using RegressionAndOtherStoriesCmdStanPlutoSupport     # also loads CmdStan.jl

hibbs = CSV.read(ros_datadir("ElectionsEconomy", "hibbs.csv"), DataFrame)

m = StanModel("hibbs", """
data {
  int<lower=1> N;
  vector[N] growth;
  vector[N] vote;
}
parameters {
  real a;
  real b;
  real<lower=0> sigma;
}
model {
  vote ~ normal(a + b * growth, sigma);
}
""")

fit = stan(m, Sample(); data=(N=nrow(hibbs), growth=hibbs.growth, vote=hibbs.vote))

post = posterior_df(fit)                            # draws as a DataFrame
ms = model_summary(post, [:a, :b, :sigma])
summary_value(ms, :b, :mean)

trankplot(post, "b")
```
