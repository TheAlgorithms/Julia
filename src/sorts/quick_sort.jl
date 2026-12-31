function quick_sort!(
    arr::AbstractVector{T},
    l::Int = 1,
    r::Int = length(arr),
) where {T}
    @inbounds while l < r
        # Median-of-three pivot reduces worst-case behavior on ordered inputs
        m = l + ((r - l) >> 1)
        a, b, c = arr[l], arr[m], arr[r]
        pivot = if a < b
            b < c ? b : (a < c ? c : a)
        else
            a < c ? a : (b < c ? c : b)
        end

        l_pos = l
        r_pos = r
        while l_pos <= r_pos
            while arr[l_pos] < pivot
                l_pos += 1
            end
            while arr[r_pos] > pivot
                r_pos -= 1
            end
            if l_pos <= r_pos
                arr[l_pos], arr[r_pos] = arr[r_pos], arr[l_pos]
                l_pos += 1
                r_pos -= 1
            end
        end

        # Recurse on the smaller partition and loop on the larger for O(log n) stack
        if r_pos - l < r - l_pos
            if l < r_pos
                quick_sort!(arr, l, r_pos)
            end
            l = l_pos
        else
            if l_pos < r
                quick_sort!(arr, l_pos, r)
            end
            r = r_pos
        end
    end
    return nothing
end
