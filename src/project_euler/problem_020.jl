"""
    Factorial Digit Sum

Find the sum of the digits in the number 100!.

# Input parameters:
- `n` : number to find sum of digits of factorial of

# Examples/Tests:
```julia
problem_020(10)     # returns 27
problem_020(37)     # returns 153
problem_020(100)    # returns 648
problem_020(-1)     # throws DomainError
```

# Reference
- https://projecteuler.net/problem=20

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_020(n::T) where {T<:Integer}
    n < 0 && throw(DomainError(n, "n must be a non-negative integer"))
    if n <= 20
        f = factorial(Int64(n))
        total = 0
        while f > 0
            f, d = divrem(f, 10)
            total += Int(d)
        end
        return total
    end
    total = 0
    for b in codeunits(string(factorial(big(n))))
        total += Int(b - 0x30)
    end
    return total
end
