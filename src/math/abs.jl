
"""
    abs_val(num)

Program to find the absolute value of a number

# Example
```julia
abs_val(-100) # returns 100
abs_val(0) # returns 0
abs_val(123.1) # returns 123.1
-1000 == abs_val(-1000) #returns false
1000 == abs_val(1000) #returns true
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function abs_val(num::N) where {N<:Real}
    return signbit(num) ? -num : num
end

"""
    abs_max(x)

Program to find the max absolute value in a vector

# Example
```julia
abs_max([1,3,4]) # returns 4
abs_max([-3,1,2]) # returns -3
abs_max([-7,-3,6]) #returns -7
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
@inline function _abs_key(v::Real)
    return v isa Base.BitSigned ? unsigned(v < 0 ? -v : v) : abs(v)
end

function abs_max(x::AbstractVector{<:Real})
    isempty(x) && throw(ArgumentError("input vector must not be empty"))
    idx = eachindex(x)
    first_i, state = iterate(idx)
    @inbounds _max = x[first_i]
    max_abs = _abs_key(_max)
    nxt = iterate(idx, state)
    @inbounds while nxt !== nothing
        i, state = nxt
        v = x[i]
        av = _abs_key(v)
        if av > max_abs
            _max = v
            max_abs = av
        end
        nxt = iterate(idx, state)
    end
    return _max
end

"""
    abs_min(x)

Program to find the min absolute value in a vector

# Example
```julia
abs_min([1,3,4]) # returns 1
abs_min([-3,1,2]) # returns 1
abs_min([-7,-3,6]) #returns -3
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function abs_min(x::AbstractVector{<:Real})
    isempty(x) && throw(ArgumentError("input vector must not be empty"))
    idx = eachindex(x)
    first_i, state = iterate(idx)
    @inbounds _min = x[first_i]
    min_abs = _abs_key(_min)
    nxt = iterate(idx, state)
    @inbounds while nxt !== nothing
        i, state = nxt
        v = x[i]
        av = _abs_key(v)
        if av < min_abs
            _min = v
            min_abs = av
        end
        nxt = iterate(idx, state)
    end
    return _min
end
