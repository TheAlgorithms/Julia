"""
    lis(arr::Array{<:Integer}, ::Val{:dp})

# Arguments:
- `arr`: sequence of integers

# Examples/Tests 
```julia
julia> lis([3, 10, 2, 1, 20], Val(:dp))
[3, 10, 20]

julia> lis([2, 2, 3], Val(:dp))
[2, 3]
```

# Brief:
Given a sequence of integers, the function finds the longest, strictly increasing, subsequence in that sequence.

# For more information:
https://cp-algorithms.com/sequences/longest_increasing_subsequence.html

# Contributed by:
- [Igor Malheiros](https://github.com/igormalheiros)
"""

function lis(arr::AbstractVector{T}, ::Val{:dp}) where {T}
    Base.require_one_based_indexing(arr)
    len = length(arr)
    len == 0 && return T[]

    memo = ones(Int, len)
    p = zeros(Int, len)

    lis_value = 1
    lis_pos = 1

    @inbounds begin
        for i in 2:len
            ai = arr[i]
            best_len = 1
            best_prev = 0
            for j in 1:(i-1)
                if arr[j] < ai && memo[j] + 1 > best_len
                    best_len = memo[j] + 1
                    best_prev = j
                end
            end
            memo[i] = best_len
            p[i] = best_prev
            if best_len > lis_value
                lis_value = best_len
                lis_pos = i
            end
        end

        lis_arr = Vector{T}(undef, lis_value)
        for k in lis_value:-1:1
            lis_arr[k] = arr[lis_pos]
            lis_pos = p[lis_pos]
        end
    end

    return lis_arr
end
