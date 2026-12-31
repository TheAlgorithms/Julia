"""
    Multiples of 3 or 5

If we list all the natural numbers below 10 that are multiples of 3 or 5, we get 3, 5, 6 and 9. The sum of these multiples is 23.

Find the sum of all the multiples of 3 or 5 below 1000.

# Input parameters:
- `limit` : Upper limit for the numbers.

# Examples/Tests:
```julia
problem_001(10)     # returns 23
problem_001(1000)   # returns 233168
problem_001(-1)     # throws DomainError
```

# Reference
- https://projecteuler.net/problem=1

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function _sum_multiples(k::Int, limit::Int)
    m = (limit - 1) ÷ k
    tri = iseven(m) ? (m ÷ 2) * (m + 1) : m * ((m + 1) ÷ 2)
    return k * tri
end

function problem_001(limit::Int)
    limit <= 1 &&
        throw(DomainError(limit, "limit must be integer greater than 1"))
    return _sum_multiples(3, limit) + _sum_multiples(5, limit) -
           _sum_multiples(15, limit)
end
