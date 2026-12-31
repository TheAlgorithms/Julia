"""
prime_check(number)

Checks to see if a number is a prime or not
    
A number is prime if it has exactly two factors: 1 and itself.

# Example

```julia
prime_check(2) # returns true
prime_check(3) # returns true
prime_check(5) # returns true
prime_check(7) # returns true
prime_check(11) # returns true
prime_check(13) # returns true
prime_check(17) # returns true
prime_check(19) # returns true
prime_check(23) # returns true
prime_check(29) # returns true
prime_check(30) # returns false
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function prime_check(number::N) where {N<:Integer}
    number < 2 && return false
    (number == 2 || number == 3) && return true
    (iseven(number) || number % 3 == 0) && return false
    limit = isqrt(number)
    i = 5
    while i <= limit
        if number % i == 0 || (i + 2 <= limit && number % (i + 2) == 0)
            return false
        end
        i += 6
    end
    return true
end
