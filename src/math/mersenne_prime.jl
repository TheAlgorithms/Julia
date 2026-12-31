"""
    is_mersenne_prime(n::Int)
A mersenne prime is a prime number that is one less than a power of 2.
Checks whether the given integer is a mersenne prime.

# Input parameters:
- `n` : The number to be checked.

# Examples/Tests:
```julia
is_mersenne_prime(3)     # returns true
is_mersenne_prime(15)    # returns false
is_mersenne_prime(8191)  # returns true
```

# Reference
- https://mathworld.wolfram.com/MersennePrime.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function _lucas_lehmer(p::Int, m::Int)
    p == 2 && return true
    prime_check(p) || return false
    s = Int128(4)
    mw = Int128(m)
    for _ in 1:(p-2)
        s = (s * s - 2) % mw
    end
    return s == 0
end

function is_mersenne_prime(n::Int)
    n > 1 || return false
    u = unsigned(n)
    # n is of the form 2^p - 1 iff u & (u + 1) == 0
    (u & (u + one(u))) == 0 || return false
    p = trailing_ones(u)
    return _lucas_lehmer(p, n)
end

"""
    get_mersenne_primes(n::Int)
A mersenne prime is a prime number that is one less than a power of 2.
Returns a list of mersenne primes upto n.

# Input parameters:
- `n` : The limit upto which mersenne primes are to be generated.

# Examples/Tests:
```julia
get_mersenne_primes(100)    # returns [3, 7, 31]
get_mersenne_primes(1000)   # returns [3, 7, 31, 127]
get_mersenne_primes(10000)  # returns [3, 7, 31, 127, 8191]
```

# Reference
- https://mathworld.wolfram.com/MersennePrime.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function get_mersenne_primes(limit::Int)
    result = Int[]
    limit < 3 && return result
    max_p = Sys.WORD_SIZE - 1
    for p in 2:max_p
        m = Int((UInt(1) << p) - 1)
        m > limit && break
        if _lucas_lehmer(p, m)
            push!(result, m)
        end
    end
    return result
end
