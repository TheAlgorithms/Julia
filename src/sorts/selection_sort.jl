function selection_sort!(arr::AbstractVector{T}) where {T}
    l = length(arr)
    @inbounds for i in 1:(l-1)
        place = i
        min_val = arr[i]
        for j in (i+1):l
            cand = arr[j]
            if cand < min_val
                place = j
                min_val = cand
            end
        end
        if place != i
            arr[place] = arr[i]
            arr[i] = min_val
        end
    end
    return nothing
end
