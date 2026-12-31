"""
Sieve of Eratosthenes is an algorithm for finding all the primes upto a limit `n`.

Reference:
-https://en.wikipedia.org/wiki/Sieve_of_Eratosthenes
"""
function eratosthenes(n::Integer)
    n < 0 && throw(DomainError(n, "limit must be non-negative"))
    n < 2 && return Int[]
    limit = Int(n)
    primes = trues(limit)
    @inbounds begin
        primes[1] = false
        for i in 4:2:limit
            primes[i] = false
        end
        for p in 3:2:isqrt(limit)
            primes[p] || continue
            for k in (p*p):(2*p):limit
                primes[k] = false
            end
        end
    end
    return findall(primes)
end
