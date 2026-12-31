"""
    is_armstrong(x)

Program to check if a number is an [Armstrong/Narcissistic number](https://en.wikipedia.org/wiki/Narcissistic_number) in decimal system.

Armstrong number is a number that is the sum of its own digits raised to the power of the number of digits.

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee)

A positive integer is called an Armstrong number (of order n) if

`abcd... = a^n + b^n + c^n + d^n +....`
"""
function is_armstrong(x::Integer)
    x < 0 && return false
    x == 0 && return true
    num_digits = ndigits(x)
    W = widen(typeof(x))
    result = zero(W)
    temp = x
    while temp > 0
        temp, digit = divrem(temp, 10)
        result += W(digit)^num_digits
    end
    return result == x
end
