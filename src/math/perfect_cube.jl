"""
    perfect_cube(number)

Check if a number is a perfect cube or not.

# Example
```jula
perfect_cube(27) # returns true
perfect_cube(4)  # returns false
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function perfect_cube(number::N) where {N<:Integer}
    number == 0 && return true
    if number isa Base.BitInteger && sizeof(number) <= 8
        target = Int128(number)
        est = round(Int128, cbrt(Float64(number)))
        for r in (est-1):(est+1)
            r * r * r == target && return true
        end
        return false
    end
    # Exact integer binary search for Int128 / UInt128 / BigInt
    a = abs(big(number))
    lo = one(BigInt)
    hi = one(BigInt) << cld(ndigits(a; base = 2), 3)
    while lo <= hi
        mid = (lo + hi) >> 1
        cube = mid * mid * mid
        if cube == a
            return true
        elseif cube < a
            lo = mid + 1
        else
            hi = mid - 1
        end
    end
    return false
end
