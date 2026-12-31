"""
    sum_gp(first_term, ratio, num_terms)

Finds sum of n terms in a geometric progression

# Input parameters

- first_term : first term of the series
- raio      : common ratio between consecutive terms -> a2/a1 or a3/a2 or a4/a3
- num_terms  : number of terms in the series till which we count sum

# Example

```julia
sum_gp(1, 2, 10)    # 1023.0
sum_gp(1, 10, 5)    # 11111.0
sum_gp(0, 2, 10)    # 0.0
sum_gp(1, 0, 10)    # 1.0
sum_gp(1, 2, 0)     # -0.0
sum_gp(-1, 2, 10)   # -1023.0
sum_gp(1, -2, 10)   # -341.0
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee)
"""
function sum_gp(first_term, ratio, num_terms)
    num_terms < 0 &&
        throw(DomainError(num_terms, "num_terms must be non-negative"))
    if ratio == 1
        return num_terms * first_term
    end
    r = float(ratio)
    a = float(first_term)
    if num_terms == 0
        return zero(a * r)
    end
    # Avoid catastrophic cancellation when ratio is very close to 1
    if r > 0 && abs(r - 1) < 1e-4
        return a * (-expm1(num_terms * log1p(r - 1)) / (r - 1))
    end
    return (a / (1 - r)) * (1 - r^num_terms)
end
