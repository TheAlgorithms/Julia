"""
    pearson_correlation(x, y)

Find the pearson correlation between two variables.

# Example:

julia> PearsonCorrelation([12,11,16,17,19,21],[11,51,66,72,12,15])
-0.2092706263573845

Contribution by: [Aru Bhardwaj](https://github.com/arubhardwaj)


"""

function pearson_correlation(x, y)
    n = length(x)
    if n != length(y)
        throw(
            DimensionMismatch(
                "inputs must have equal length (got $n and $(length(y)))",
            ),
        )
    end
    n == 0 && return NaN

    mean_x = sum(x) / n
    mean_y = sum(y) / n
    xy = zero(promote_type(typeof(mean_x), typeof(mean_y)))
    xx = zero(real(mean_x))
    yy = zero(real(mean_y))
    for (xi, yi) in zip(x, y)
        dx = xi - mean_x
        dy = yi - mean_y
        xy += conj(dx) * dy
        xx += abs2(dx)
        yy += abs2(dy)
    end
    denom = sqrt(xx) * sqrt(yy)
    r = xy / denom
    if r isa Real && !isnan(r)
        return clamp(r, -one(r), one(r))
    end
    return r
end
