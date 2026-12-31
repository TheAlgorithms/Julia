"""
    rabbits(n::Integer, k::Integer)

Problem: https://rosalind.info/problems/fib/

Given: Two numbers:
          - n => number of months
          - k => number of rabbits litter per each pair 

Returns: Number of rabbits after n months

Contributed by:- [Nikola Mircic](https://github.com/Nikola-Mircic)
"""

function rabbits(n::Integer, k::Integer)
    n < 0 && throw(DomainError(n, "n must be non-negative"))
    k < 0 && throw(DomainError(k, "k must be non-negative"))
    T = promote_type(Int, typeof(n), typeof(k))
    n == 0 && return zero(T)
    a = one(T) # First generation
    b = one(T) # Second generation
    kv = convert(T, k)
    # Recurrence: F(i) = F(i - 1) + k * F(i - 2)
    for _ in 3:n
        a, b = b, b + kv * a
    end
    return b
end
