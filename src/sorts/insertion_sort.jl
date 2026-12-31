function insertion_sort!(arr::AbstractVector{T}) where {T}
    n = length(arr)
    @inbounds for i in 2:n
        temp = arr[i]
        j = i - 1
        while j > 0 && arr[j] > temp
            arr[j+1] = arr[j]
            j -= 1
        end
        arr[j+1] = temp
    end
    return nothing
end
