"""
    factorial_iterative(n)

Finds factorial of a number using Iterative method

# Example
```julia
factorial_iterative(5)      # returns 120
factorial_iterative(-1)     # returns error
```
# Reference
- factorial of a positive integer -- https://en.wikipedia.org/wiki/Factorial

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function factorial_iterative(n::Integer)
    if n < 0
        error("factorial_iterative() only accepts non-negative integral values")
    end
    if n <= 20
        res = Int64(1)
        for i in 2:Int64(n)
            res *= i
        end
        return BigInt(res)
    end
    return factorial(big(n))
end

"""
    factorial_recursive(n)

Finds factorial of a number using recursive method

# Example
```julia
factorial_recursive(5)      # returns 120
```
# Reference
- factorial of a positive integer -- https://en.wikipedia.org/wiki/Factorial

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function _factorial_recursive(n::Integer)::BigInt
    n <= 1 && return one(BigInt)
    return n * _factorial_recursive(n - 1)
end

function factorial_recursive(n::Integer)::BigInt
    if n < 0
        error("factorial_recursive() only accepts non-negative integral values")
    end
    return _factorial_recursive(n)
end
