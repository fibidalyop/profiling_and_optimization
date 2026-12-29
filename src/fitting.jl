function calculate_lsq(x::AbstractArray, y::AbstractArray)
    @assert length(x) == length(y) "Input arrays must be the same length"
    N = length(x)
    sum_xy = sum(prod, zip(x, y))
    sum_xx = sum(prod, zip(x, x))
    sum_x = sum(x)
    sum_y = sum(y)

    slope = (N*sum_xy - sum_x*sum_y)/(N*sum_xx - (sum_x)^2)
    intercept = (sum_y - slope*sum_x)/N

    return slope, intercept
end