"""
    partitions_recursive(n)

Finds partitions of an integer using recursion.

A partition of a positive integer n, also called an integer partition,
is a way of writing n as a sum of positive integers.

There are 7 partitions of 5:
5
4 + 1
3 + 2
3 + 1 + 1
2 + 2 + 1
2 + 1 + 1 + 1
1 + 1 + 1 + 1 + 1

Partitions of n is equal to the sum of partitions of n with k parts.

``P \\left ( n \\right ) = \\sum_{k=1}^{n} P_{k} \\left ( n \\right )``

Partitions of n with k parts is the sum of
partitions of n-1 with k-1 parts and,
partitions of n-k with k parts.

``P_{k}\\left ( n \\right ) = 
P_{k-1}\\left ( n - 1 \\right ) + P_{k}\\left ( n - k \\right )``

# Example
```julia
partitions_recursive(0)      # returns 1
partitions_recursive(1)      # returns 1
partitions_recursive(10)     # returns 42
partitions_recursive(-1)     # returns DomainError
```
# References
- Partitions of a positive integer -- https://en.wikipedia.org/wiki/Partition_function_(number_theory)
- Partitions of a positive integer -- https://www.whitman.edu/mathematics/cgt_online/book/section03.03.html

# Contributor
- [Vaishakh C R](https://github.com/Whiteshark-314)
"""
function partitions_recursive(n::N)::BigInt where {N<:Integer}
    n < 0 && throw(
        DomainError(
            n,
            "partitions_recursive() only accepts non-negative integral values",
        ),
    )
    n == 0 && return one(BigInt)
    ni = Int(n)
    # Euler's pentagonal number theorem: O(n * sqrt(n)) exact BigInt partitions
    p = Vector{BigInt}(undef, ni + 1)
    @inbounds begin
        p[1] = one(BigInt) # p(0) = 1
        for m in 1:ni
            acc = zero(BigInt)
            k = 1
            while true
                g1 = (k * (3 * k - 1)) >> 1
                g1 > m && break
                sign = isodd(k) ? 1 : -1
                acc += sign * p[m-g1+1]
                g2 = g1 + k
                if g2 <= m
                    acc += sign * p[m-g2+1]
                end
                k += 1
            end
            p[m+1] = acc
        end
        return p[ni+1]
    end
end

function partitions_k_parts(n::Integer, k::Integer)::BigInt
    if n < 0 || k < 0
        throw(
            DomainError(
                (n, k),
                "partitions_k_parts() only accepts non-negative integral values",
            ),
        )
    end
    if (n == 0 && k == 0) || (n > 0 && k == 1) || n == k
        return one(BigInt)
    elseif k == 0 || k > n
        return zero(BigInt)
    end
    return partitions_k_parts(n - 1, k - 1) + partitions_k_parts(n - k, k)
end
