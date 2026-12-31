"""
    least_common_multiple(a::Int, b::Int)

Finds the least common multiple of two integers

# Arguments:
- `a`: First of two integers
- `b`: Second of two integers

# Examples/Tests:
```julia
least_common_multiple(12, 76) # returns 228
least_common_multiple(5, -10) # returns 10
```

# References:
- https://en.wikipedia.org/wiki/Least_common_multiple 
- https://www.javatpoint.com/python-find-lcm 
"""

function least_common_multiple(a::Integer, b::Integer)
    (a == 0 || b == 0) && return zero(promote_type(typeof(a), typeof(b)))
    return abs((a ÷ gcd(a, b)) * b)
end
