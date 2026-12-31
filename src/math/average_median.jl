"""
    median(nums)

Finds median of a vector of numbers

## Example

```julia
median([2,1,3,4])                   # returns 2.5
median([2, 70, 6, 50, 20, 8, 4])    # returns 8
median([0])                         # returns 0
```

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee) and [Rratic](https://github.com/Rratic)
"""
function median(nums::AbstractVector{T}) where {T<:Real}
    len = length(nums)
    len == 0 && throw(ArgumentError("input vector must not be empty"))
    if T <: AbstractFloat && any(isnan, nums)
        return convert(float(T), NaN)
    end
    buf = copy(nums)
    mid_index = len >>> 1
    if iseven(len)
        pair = partialsort!(buf, mid_index:(mid_index+1))
        return pair[1] / 2 + pair[2] / 2
    else
        return partialsort!(buf, mid_index + 1)
    end
end
