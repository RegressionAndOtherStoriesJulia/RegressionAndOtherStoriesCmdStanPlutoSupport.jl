"""
    getellipsepoints(μ, Σ, confidence = 0.95)

Points on the `confidence` ellipse of a two-dimensional normal distribution with
mean `μ` and covariance matrix `Σ`.

Returns a tuple `(x, y)` of 100 points each. Needs Makie or CairoMakie.

# Example

```julia
lines!(getellipsepoints(μ, Σ)...)
lines!(getellipsepoints(μ, Σ, 0.5)...)
```

See ROS chapter 8 in RegressionAndOtherStoriesCmdStanPluto.
"""
function getellipsepoints() end

function _getellipsepoints() end

export
    getellipsepoints,
    _getellipsepoints
