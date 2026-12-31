"""
BogoSort(array)

Sort an array by randomly shuffling its elements and checking if the resulting array is sorted.

Bogo Sort Steps
1. Randomly rearrange elements in array
2. Check if sorted. If not, repeat step 1
"""

function bogo_sort!(array::AbstractVector{T}) where {T}
    if T <: AbstractFloat && any(isnan, array)
        throw(ArgumentError("cannot sort array containing NaN"))
    end
    while !issorted(array)
        Random.shuffle!(array)
    end
    return array
end
