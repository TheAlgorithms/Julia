"""
    combination(n, r)
        
returns the number of ways picking r unordered outcomes from
n possibilities, without repetition

# Arguments:
- `n`: Positive integers of items to choose from
- 'r': Positive integers of items to choose

Contributed By:- [Mayur Dahibhate](https://github.com/mayurdahibhate)
"""

function combination(n::Integer, r::Integer)
    n < 0 && throw(DomainError(n, "n must be non-negative"))
    return binomial(n, r)
end
