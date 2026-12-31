"""
    Largest prime factor

The prime factors of 13195 are 5, 7, 13 and 29.

What is the largest prime factor of the number 600851475143 ?

# Input parameters:
- `number` : Number to find the largest prime factor of.

# Examples/Tests:
```julia
problem_003(17)             # returns 17
problem_003(13195)          # returns 29
problem_003(600851475143)   # returns 6857
problem_003(-1)             # throws DomainError
```

# Reference
- https://projecteuler.net/problem=3

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_003(number::T) where {T<:Integer}
    number <= 1 &&
        throw(DomainError(number, "Number must be integer greater than 1"))
    n = number
    last_factor = one(T)
    if iseven(n)
        last_factor = T(2)
        while iseven(n)
            n >>= 1
        end
    end
    f = T(3)
    while f <= n ÷ f
        if n % f == 0
            last_factor = f
            while n % f == 0
                n ÷= f
            end
        end
        f += 2
    end
    return n > 1 ? n : last_factor
end
