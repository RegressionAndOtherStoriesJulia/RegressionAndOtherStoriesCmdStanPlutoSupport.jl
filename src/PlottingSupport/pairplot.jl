"""
    pairplot(df; stride = 1, colormap = :thermal, fsize = default_figure_resolution)

A grid of scatter plots of every column of `df` against every other column.

## Arguments
* `df::DataFrame` : the values, e.g. posterior draws
* `stride = 1` : plot every `stride`-th row
* `colormap = :thermal` : colors the points by row order
* `fsize` : figure size

Returns a Makie `Figure`. Needs Makie or CairoMakie.
"""
function pairplot() end

export
    pairplot
