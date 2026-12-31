"""
    collatz_sequence(n)

Collatz conjecture: start with any positive integer n. The next term is
obtained as follows:
	If n term is even, the next term is: n / 2 .
	If n is odd, the next term is: 3 * n + 1.
The conjecture states the sequence will always reach 1 for any starting value n.
"""

function collatz_sequence(n::N) where {N<:Integer}
    n <= 0 && throw(DomainError(n, "n must be a positive integer"))
    sequence = N[n]
    while n != 1
        n = isodd(n) ? Base.checked_add(Base.checked_mul(n, N(3)), one(N)) : n >> 1
        push!(sequence, n)
    end
    return sequence
end
