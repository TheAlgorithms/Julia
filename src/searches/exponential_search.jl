"""
	 exponential_search(arr::AbstractArray{T,1}, x::T) where {T <: Real}

Exponential Search in 1-D array
Time Complexity:  O(Log n)
# Exponential Search
It works in O(Log n) time
Exponential search involves two steps:
- Find range where element is present
- Do Binary Search in above found range.
### Time Complexity :
O(Log n)
Applications of Exponential Search:
Exponential Binary Search is particularly useful for unbounded searches, where size of array is infinite. Please refer Unbounded Binary Search for an example.
It works better than Binary Search for bounded arrays, and also when the element to be searched is closer to the first element.

Contributed By:- [Ash](https://github.com/ashwani-rathee)
"""
function exponential_search(arr::AbstractArray{T,1}, x::Real) where {T<:Real}
    n = length(arr)
    n == 0 && return -1
    @inbounds begin
        arr[1] == x && return 1
        arr[1] > x && return -1

        lo = 1
        i = 1
        half_n = n >> 1
        while i < n && arr[i] <= x
            lo = i
            i = i > half_n ? n : i << 1
        end
    end
    return binary_search(arr, lo, min(i, n), x)
end
