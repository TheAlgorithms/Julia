"""
    lis(arr::Array{<:Integer}, ::Val{:bs})

# Arguments:
- `arr`: sequence of integers

# Examples/Tests 
```julia
julia> lis([3, 10, 2, 1, 20], Val(:bs))
[3, 10, 20]

julia> lis([2, 2, 3], Val(:bs))
[2, 3]
```

# Brief:
Given a sequence of integers, the function finds the longest, strictly increasing, subsequence in that sequence.

# For more information:
https://cp-algorithms.com/sequences/longest_increasing_subsequence.html

# Contributed by:
- [Igor Malheiros](https://github.com/igormalheiros)
"""

function lis(arr::AbstractVector{T}, ::Val{:bs}) where {T}
    Base.require_one_based_indexing(arr)
    len = length(arr)
    len == 0 && return T[]

    memo = Vector{T}(undef, len)
    p = Vector{Int}(undef, len)

    lis_len = 1
    @inbounds begin
        memo[1] = arr[1]
        p[1] = 1

        for i in 2:len
            x = arr[i]
            pos = searchsortedfirst((@view memo[1:lis_len]), x)
            p[i] = pos
            if pos > lis_len
                lis_len = pos
            end
            memo[pos] = x
        end

        lis_arr = Vector{T}(undef, lis_len)
        last_pos = lis_len
        for i in len:-1:1
            if p[i] == last_pos
                lis_arr[last_pos] = arr[i]
                last_pos -= 1
                last_pos == 0 && break
            end
        end
    end

    return lis_arr
end
