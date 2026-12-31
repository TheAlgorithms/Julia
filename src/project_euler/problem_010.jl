"""
    Summation of primes

The sum of the primes below 10 is 2 + 3 + 5 + 7 = 17.

Find the sum of all the primes below two million.

# Input parameters:
- `n` : Upper limit of primes.

# Examples/Tests:
```julia
problem_010(1)          # returns 0
problem_010(10)         # returns 17
problem_010(2000000)    # returns 142913828922
problem_010(-1)         # throws DomainError
```

# Reference
- https://projecteuler.net/problem=10

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_010(n::Int)
    n < 1 && throw(DomainError(n, "n must be a natural number"))
    n <= 2 && return Int64(0)
    limit = n - 1
    # Odd-only BitVector sieve: index i represents odd integer 2i + 1
    max_i = (limit - 1) >> 1
    is_prime = trues(max_i)
    p_max_i = (isqrt(limit) - 1) >> 1
    @inbounds for i in 1:p_max_i
        is_prime[i] || continue
        p = (i << 1) + 1
        start_i = (p * p - 1) >> 1
        for j in start_i:p:max_i
            is_prime[j] = false
        end
    end

    total = Int64(2)
    @inbounds for i in 1:max_i
        if is_prime[i]
            total += Int64((i << 1) + 1)
        end
    end
    return total
end
