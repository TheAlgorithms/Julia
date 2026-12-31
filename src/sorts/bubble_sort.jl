function bubble_sort!(array::AbstractVector{T}) where {T}
    n = length(array)
    @inbounds while n > 1
        last_swap = 0
        for j in 1:(n-1)
            if array[j] > array[j+1]
                array[j], array[j+1] = array[j+1], array[j]
                last_swap = j
            end
        end
        n = last_swap
    end
    return nothing
end
