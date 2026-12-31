"""
    Sum square difference

The sum of the squares of the first ten natural numbers is,
    1^2 + 2^2 + ... + 10^2 = 385

The square of the sum of the first ten natural numbers is,
    (1 + 2 + ... + 10)^2 = 55^2 = 3025

Hence the difference between the sum of the squares of the first ten natural numbers and the square of the sum is 3025 - 385 = 2640.
Find the difference between the sum of the squares of the first one hundred natural numbers and the square of the sum.

# Input parameters:
- `n` : limit upto which to find the sum square difference.

# Examples/Tests:
```julia
problem_006(10)     # returns 2640
problem_006(100)    # returns 25164150
problem_006(-1)     # throws DomainError
```

# Reference
- https://projecteuler.net/problem=6

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_006(n::Int)
    n <= 0 && throw(DomainError(n, "n must be a natural number"))
    # Closed form: (n*(n+1)/2)^2 - n*(n+1)*(2n+1)/6
    tri = iseven(n) ? Base.checked_mul(n ÷ 2, n + 1) :
          Base.checked_mul(n, (n + 1) ÷ 2)
    sq_of_sum = Base.checked_mul(tri, tri)
    sum_of_sq = if tri % 3 == 0
        Base.checked_mul(tri ÷ 3, Base.checked_add(Base.checked_mul(2, n), 1))
    else
        Base.checked_mul(tri, Base.checked_add(Base.checked_mul(2, n), 1) ÷ 3)
    end
    return sq_of_sum - sum_of_sq
end
