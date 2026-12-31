"""
prime_factors(number)

Returns prime factors of `number` as a vector

# Example

```julia
prime_factors(50)          # returns [2,5,5]
prime_factors(0)           # returns []
prime_factors(100)         # returns [2, 2, 5, 5]
prime_factors(2560)        # returns [2, 2, 2, 2, 2, 2, 2, 2, 2, 5]
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee)
"""
function prime_factors(number::N) where {N<:Integer}
    factors = N[]
    number <= 1 && return factors
    while iseven(number)
        push!(factors, N(2))
        number >>= 1
    end
    i = N(3)
    limit = isqrt(number)
    while i <= limit
        if number % i == 0
            while number % i == 0
                push!(factors, i)
                number ÷= i
            end
            limit = isqrt(number)
        end
        i += 2
    end
    if number > 1
        push!(factors, number)
    end
    return factors
end
