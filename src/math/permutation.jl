"""
    permutation(n, r)
        
    returns the number of ways to choose r items from n items
    with order and without repetition

# Arguments:
- `n`: Positive integers of items to choose from
- 'r': Positive integers of items to choose

Contributed By:- [Mayur Dahibhate](https://github.com/mayurdahibhate)
"""

function permutation(n::Integer, r::Integer)
    n < 0 && throw(DomainError(n, "n must be non-negative"))
    T = promote_type(typeof(n), typeof(r))
    (r < 0 || r > n) && return zero(T)
    res = one(T)
    for k in (n-r+1):n
        res = Base.checked_mul(res, convert(T, k))
    end
    return res
end
