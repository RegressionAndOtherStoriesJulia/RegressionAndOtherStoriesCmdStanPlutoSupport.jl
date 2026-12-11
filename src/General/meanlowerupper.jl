"""
    meanlowerupper(data, PI = (0.055, 0.945))

The mean and the `PI` quantiles of each **row** of the matrix `data`, e.g.
simulated values with one row per x value and one column per draw.

Returns a NamedTuple `(mean, lower, upper, raw)`, where `raw` is `data`.

See `estimparam` for the same per column.
"""
function meanlowerupper(data, PI = (0.055, 0.945))
    m = mean.(eachrow(data))
    lower = quantile.(eachrow(data), PI[1])
    upper = quantile.(eachrow(data), PI[2])
    return (mean = m,
            lower = lower,
            upper = upper,
            raw = data)
end

export
    meanlowerupper