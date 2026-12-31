"""
    krishnamurthy(number)

Check if a number is a Krishnamurthy number or not

# Details

It is also known as Peterson Number. 

A Krishnamurthy Number is a number whose sum of the
factorial of the digits equals to the original
number itself.

For example: 145 = 1! + 4! + 5!
    So, 145 is a Krishnamurthy Number

# Example

```julia
krishnamurthy(145) # returns true
krishnamurthy(240) # returns false
krishnamurthy(1)   # returns true 
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee)
"""
const _DIGIT_FACTORIALS = (1, 1, 2, 6, 24, 120, 720, 5040, 40320, 362880)

function krishnamurthy(number)
    if !(number isa Real && isfinite(number)) ||
       number != trunc(number) ||
       number < 0
        error("krishnamurthy() only accepts non-negative integral values")
    end
    # 0! = 1 != 0, and for >= 8 digits d * 9! < 10^(d - 1)
    (number == 0 || number > 2_540_160) && return false
    n = Int(number)
    total = 0
    temp = n
    while temp > 0
        temp, digit = divrem(temp, 10)
        @inbounds total += _DIGIT_FACTORIALS[digit+1]
    end
    return total == n
end
