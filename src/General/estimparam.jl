"""
    estimparam(data, PI = (0.055, 0.945))

The mean and the `PI` quantiles of each column of `data` (a DataFrame or a
matrix, e.g. posterior draws with one column per parameter).

Returns a tuple `(means, lower, upper)` of vectors, one value per column.

# Example

```julia
m, l, u = estimparam(post)
```
"""
function estimparam(data, PI = (0.055, 0.945))
    m = mean.(eachcol(data))
    lower = quantile.(eachcol(data), PI[1])
    upper = quantile.(eachcol(data), PI[2])
    return m, lower, upper
end

export
    estimparam