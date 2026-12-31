"""
    Longest Collatz Sequence

The following iterative sequence is defined for the set of positive integers:
n -> n/2  (n is even)
n -> 3n+1 (n is odd)
Although it has not been proved yet (Collatz Problem), it is thought that all starting numbers finish at 1.
Which starting number, under one million, produces the longest chain?

# Input parameters:
- `n` : upper bound on the starting number

# Examples/Tests:
```julia
problem_014(10)         # returns 9
problem_014(250)        # returns 231
problem_014(1000000)    # returns 837799
problem_014(-1)         # throws DomainError
```

# Reference
- https://projecteuler.net/problem=14

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function _collatz_len_cached(x::Int, cache::Vector{Int})
    n = length(cache)
    steps = 0
    cur = x
    while cur > 1
        if cur <= n
            @inbounds c = cache[cur]
            if c != 0
                steps += c
                break
            end
        end
        if iseven(cur)
            cur >>= 1
            steps += 1
        else
            cur = Base.checked_add(Base.checked_add(cur, cur >> 1), 1)
            steps += 2
        end
    end
    total = cur == 1 ? steps + 1 : steps
    if x <= n
        @inbounds cache[x] = total
    end
    return total
end

function problem_014(n::Integer)
    n < 1 && throw(DomainError(n, "n must be a natural number"))
    ni = Int(n)
    cache = zeros(Int, ni)
    @inbounds cache[1] = 1
    best_i = 1
    best_len = 1
    for i in 2:ni
        len = _collatz_len_cached(i, cache)
        if len > best_len
            best_len = len
            best_i = i
        end
    end
    return best_i
end

function collatz_length(x::Integer)
    x < 1 && throw(DomainError(x, "x must be a natural number"))
    steps = 1
    cur = x
    while cur > 1
        if iseven(cur)
            cur >>= 1
            steps += 1
        else
            cur = Base.checked_add(Base.checked_add(cur, cur >> 1), 1)
            steps += 2
        end
    end
    return steps
end
