"""
    amicable_pairs(n::Int)
Two unique natural numbers are said to form an amicable pair when them sum of proper divisors of each is equal to the other number.

# Input parameters:
- `n` : Finds amicable pairs below n.

# Examples/Tests:
```julia
amicable_pairs(10)      # returns []
amicable_pairs(400)     # returns [220 => 284]
amicable_pairs(2000)    # returns [220 => 284, 1184 => 1210]
amicable_pairs(-1)      # throws DomainError
```

# Reference
- https://mathworld.wolfram.com/AmicablePair.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function amicable_pairs(n::Int)
    n <= 0 && throw(DomainError(n, "Input must be a positive integer"))
    limit = n - 1
    result = Vector{Pair{Int,Int}}()
    limit < 2 && return result

    # Sum of proper divisors for every integer in 1:(n - 1)
    factor_sums = zeros(Int, limit)
    @inbounds for i in 1:(limit÷2)
        for j in (2i):i:limit
            factor_sums[j] += i
        end
    end

    @inbounds for x in 1:limit
        y = factor_sums[x]
        # y < x avoids double-counting and ensures y is in bounds 1:limit
        if 0 < y < x && factor_sums[y] == x
            push!(result, y => x)
        end
    end
    return result
end
