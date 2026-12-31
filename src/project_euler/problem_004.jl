"""
    Largest palindrome product

A palindromic number reads the same both ways. The largest palindrome made from the product of two 2-digit numbers is 9009 = 91 × 99.

Find the largest palindrome made from the product of two 3-digit numbers.

# Examples/Tests:
```julia
problem_004()   # returns 906609
```

# Reference
- https://projecteuler.net/problem=4

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_004()
    best = 0
    for i in 999:-1:100
        i * 999 <= best && break
        # Every 6-digit palindrome is divisible by 11
        if i % 11 == 0
            j_start = 999
            j_step = -1
        else
            j_start = 990
            j_step = -11
        end
        for j in j_start:j_step:i
            num = i * j
            num <= best && break
            if is_palindrome(num)
                best = num
            end
        end
    end
    return best
end

function is_palindrome(n::Int)
    n < 0 && return false
    rev = 0
    num = n
    while num != 0
        num, rem = divrem(num, 10)
        rev = 10 * rev + rem
    end
    return rev == n
end
