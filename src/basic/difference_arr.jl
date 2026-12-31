"""
    Difference array

# Brief:
    For any array A with N numbers, we can create difference array D with N numbers also.
    Every k-th element of D is equal to difference between A[k] and A[k-1]
        D[k] = A[k] - A[k-1]

# Complexity of some operations
    - add some value x to the m consecutive elements of array - O(1)
    - print array after any numbers of changes                - O(N)

# Functions
    - create_diff_arr(original::Array{<:Number})
        * Create difference array for array 'original'
    - calculate_arr(diff_arr::Array{<:Number})
        * Recreate the original array from the given difference array
    - add_to_arr(diff_arr::Array{<:Number}, l::Int, r::Int, x::Number)
        * Add x to all elements with index from [l, r]


# Contributed by: [Nikola Mircic](https://github.com/Nikola-Mircic)
"""
module DifferenceArray
# Create difference array for array 'original'
# Parameters:
#   - original - an array which is used for calculating the difference array
function create_diff_arr(original::AbstractArray{T}) where {T<:Number}
    n = length(original)
    diff_arr = similar(original)
    n == 0 && return diff_arr

    @inbounds begin
        diff_arr[1] = original[1]
        for i in 2:n
            diff_arr[i] = original[i] - original[i-1]
        end
    end

    return diff_arr
end

# Create a original array from the given difference array
# Parameters:
#   - diff_arr - an difference array which is used for calculating the original array
function calculate_arr(diff_arr::AbstractArray{T}) where {T<:Number}
    n = length(diff_arr)
    arr = similar(diff_arr)
    n == 0 && return arr

    @inbounds begin
        acc = diff_arr[1]
        arr[1] = acc
        for i in 2:n
            acc += diff_arr[i]
            arr[i] = acc
        end
    end

    return arr
end

# Add x to all elements with index from [l, r]
# Parameters:
#   - diff_arr - a difference array of the array you want to change
#   - l - leftmost index of the affected range
#   - r - rightmost index of the affected range
#   - x - a value to be added to all elements from a given range
function add_to_arr(
    diff_arr::AbstractArray{T},
    l::Int,
    r::Int,
    x::Number,
) where {T<:Number}
    n = length(diff_arr)
    if l > r
        throw(ArgumentError("l ($l) must be less than or equal to r ($r)"))
    end
    if l < 1 || r > n
        throw(BoundsError(diff_arr, l:r))
    end
    @inbounds begin
        diff_arr[l] += x
        if r < n
            diff_arr[r+1] -= x
        end
    end
    return diff_arr
end
end
