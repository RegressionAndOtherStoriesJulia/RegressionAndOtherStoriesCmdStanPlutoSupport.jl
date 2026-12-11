
"""
    lin(a, b, c, x...)

The linear predictor `a + b * c + x[1] * x[2] + x[3] * x[4] + ...`, computed
element-wise: `x` holds pairs of coefficient and predictor.

# Example

```julia
mu = lin(post.a, post.b1, weight, post.b2, weight .^ 2)
```
"""
function lin(a, b, c, x...)
    result = @. a + b * c
    for i in 1:2:length(x)
        @. result += x[i] * x[i+1]
    end
    return result
end

export
    lin