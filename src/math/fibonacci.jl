"""
    fib_recursive(n::Int)

Finds the first n fibonacci number using recursive method.

# Arguments:
- `n` : Number of fibonacci numbers required

# Examples/Tests
```julia
fib_recursive(1)    # returns [0]
fib_recursive(2)    # returns [0, 1]
fib_recursive(6)    # returns [0, 1, 1, 2, 3, 5]
fib_recursive(10)   # returns [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
fib_recursive(-1)   # throws DomainError
```

# Reference
- https://mathworld.wolfram.com/FibonacciNumber.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function fib_recursive(n::Int)
    n <= 0 && throw(DomainError(n, "n must be a positive integer"))
    if Int === Int64 && n > 93
        throw(OverflowError("Fibonacci term exceeds typemax(Int64) for n > 93"))
    end
    function get_nth_term(i::Int)
        if i == 1
            return 0
        elseif i == 2
            return 1
        else
            return get_nth_term(i - 1) + get_nth_term(i - 2)
        end
    end
    return [get_nth_term(i) for i in 1:n]
end

"""
    fib_recursive_memo(n::Int)

Finds the first n fibonacci number using recursive method and memoization.

# Arguments:
- `n` : Number of fibonacci numbers required

# Examples/Tests
```julia
fib_recursive_memo(1)    # returns [0]
fib_recursive_memo(2)    # returns [0, 1]
fib_recursive_memo(6)    # returns [0, 1, 1, 2, 3, 5]
fib_recursive_memo(10)   # returns [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
fib_recursive_memo(-1)   # throws DomainError
```

# Reference
- https://mathworld.wolfram.com/FibonacciNumber.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function fib_recursive_memo(n::Int)
    n <= 0 && throw(DomainError(n, "n must be a positive integer"))
    if Int === Int64 && n > 93
        throw(OverflowError("Fibonacci term exceeds typemax(Int64) for n > 93"))
    end
    cache = Vector{Int}(undef, n)
    computed = falses(n)
    @inbounds begin
        cache[1] = 0
        computed[1] = true
        if n >= 2
            cache[2] = 1
            computed[2] = true
        end
    end
    function get_nth_term(i::Int)
        @inbounds if computed[i]
            return cache[i]
        end
        value = get_nth_term(i - 1) + get_nth_term(i - 2)
        @inbounds begin
            cache[i] = value
            computed[i] = true
        end
        return value
    end
    for i in 1:n
        get_nth_term(i)
    end
    return cache
end

"""
    fib_iterative(n::Int)

Finds the first n fibonacci number using iterative method.

# Arguments:
- `n` : Number of fibonacci numbers required

# Examples/Tests
```julia
fib_iterative(1)    # returns [0]
fib_iterative(2)    # returns [0, 1]
fib_iterative(6)    # returns [0, 1, 1, 2, 3, 5]
fib_iterative(10)   # returns [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]
fib_iterative(-1)   # throws DomainError
```

# Reference
- https://mathworld.wolfram.com/FibonacciNumber.html

Contributed by [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function fib_iterative(n::Int)
    n <= 0 && throw(DomainError(n, "n must be a positive integer"))
    if Int === Int64 && n > 93
        throw(OverflowError("Fibonacci term exceeds typemax(Int64) for n > 93"))
    end
    result = Vector{Int}(undef, n)
    @inbounds begin
        result[1] = 0
        if n >= 2
            result[2] = 1
            a, b = 0, 1
            for i in 3:n
                a, b = b, a + b
                result[i] = b
            end
        end
    end
    return result
end
