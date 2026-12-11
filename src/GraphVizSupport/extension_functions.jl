#GraphViz extension functions

"""
    create_png_image(g::GraphViz.Graph)

Render a GraphViz graph as an image that Makie can show with `image!`.
Needs GraphViz and CairoMakie.
"""
function create_png_image() end
function gvplot() end
"""
    to_gv(g, vars)

GraphViz `dot` string of a graph estimated by the FCI algorithm.

`g` is the `MetaDiGraph` returned by `CausalInference.fcialg`; `vars` gives the
node names, in column order. Edge marks become arrowheads (arrow → `normal`,
circle → `odot`, tail → `dot`). Used for `FCIDAG.est_g_dot_str`; pass the
result to `gvplot` to draw it.

Needs GraphViz and CairoMakie.
"""
function to_gv() end
function is_in() end
function get_mark() end

export
    create_png_image,
    gvplot,
    is_in,
    get_mark,
    to_gv