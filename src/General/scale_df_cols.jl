using DataFrames, Statistics
import Distributions: scale!

"""
    scale_df_cols!(df, var, ext = "_s")

Add standardized copies of one or more columns to a DataFrame: each value
minus the column mean, divided by the column standard deviation.

### Arguments
* `df::DataFrame` : DataFrame
* `var::Union{Symbol, Vector{Symbol}}` : column(s) to scale
* `ext::String = "_s"` : suffix for the name of the new column(s)

### Returns
With a vector of columns, `df`; with a single column, the new column.

### Example
```julia
scale_df_cols!(df, :var1)            # adds :var1_s
scale_df_cols!(df, [:var1, :var2])
```
"""
function scale_df_cols!(
    df::DataFrame, 
    vars::Vector{Symbol}, 
    ext="_s")

    for var in vars
        mean_var = mean(df[!, var])
        std_var = std(df[!, var])

        df[!, Symbol("$(String(var))$ext")] = 
            (df[:, var] .- mean_var)/std_var
    end
    df
end

function scale_df_cols!(
    df::DataFrame, 
    var::Symbol, 
    ext="_s")

    mean_var = mean(df[!, var])
    std_var = std(df[!, var])

    df[!, Symbol("$(String(var))$ext")] = 
        (df[:, var] .- mean_var)/std_var

end

export
    scale_df_cols!
    