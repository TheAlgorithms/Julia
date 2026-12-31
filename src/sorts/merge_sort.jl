function merge_sort!(
    arr::AbstractVector{T},
    l::Int = 1,
    r::Int = length(arr),
    temp::AbstractVector{T} = Vector{T}(undef, max(0, r - l + 1)),
) where {T}
    l >= r && return nothing
    if l < 1 || r > length(arr)
        throw(BoundsError(arr, l:r))
    end
    if length(temp) < r - l + 1
        throw(BoundsError(temp, 1:(r-l+1)))
    end
    # split (reuse single preallocated buffer across all recursive calls)
    mid = l + ((r - l) >> 1)
    merge_sort!(arr, l, mid, temp)
    merge_sort!(arr, mid + 1, r, temp)

    @inbounds begin
        # Already sorted across boundary: skip merge completely
        arr[mid] <= arr[mid+1] && return nothing

        l_pos = l
        r_pos = mid + 1
        t_pos = 1
        while l_pos <= mid && r_pos <= r
            if arr[l_pos] <= arr[r_pos]
                temp[t_pos] = arr[l_pos]
                l_pos += 1
            else
                temp[t_pos] = arr[r_pos]
                r_pos += 1
            end
            t_pos += 1
        end
        # Remaining right-half elements are already in their final positions
        while l_pos <= mid
            temp[t_pos] = arr[l_pos]
            l_pos += 1
            t_pos += 1
        end
        merged = t_pos - 1
        for i in 1:merged
            arr[l+i-1] = temp[i]
        end
    end
    return nothing
end
