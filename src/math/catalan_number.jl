"""
    catalan(n::Int)
In combinatorial mathematics, the Catalan numbers are a sequence of natural numbers that occur in various counting problems, often involving recursively defined objects.


# Input parameters:
- `n` : index of the catalan number.

# Examples/Tests:
```julia
catalan(0)  # returns 1
catalan(3)  # returns 5
catalan(8)  # returns 1430
catalan(-1) # throws DomainError
```

# Reference
- https://mathworld.wolfram.com/CatalanNumber.html

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function catalan(n::Integer)
    n < 0 && throw(DomainError(n, "Only defined for non-negative n"))
    nb = big(n)
    return binomial(2 * nb, nb) ÷ (nb + 1)
end
