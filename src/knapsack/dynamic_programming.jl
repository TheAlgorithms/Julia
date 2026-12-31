"""
    zero_one_pack!(capacity::N, weights::V, values::V, dp::V) where {N <: Number,V <: AbstractVector}
This does 0-1 (each item can be chosen only once) knapsack :
pack capacity = capacity
weight of each item = weights
value of each item = values
dp array is what the function works on
It returns the ans (dp[capacity])
```
julia> dp=zeros(Int,30)
julia> zero_one_pack!(20,[1,3,11],[2,5,30],dp)
37
```
"""
function zero_one_pack!(
    capacity::Integer,
    weights::AbstractVector,
    values::AbstractVector,
    dp::AbstractVector,
)
    capacity < 0 && throw(ArgumentError("capacity must be non-negative"))
    capacity == 0 && return zero(eltype(dp))
    if length(dp) < capacity
        throw(BoundsError(dp, 1:capacity))
    end
    for i in eachindex(weights, values)
        w = weights[i]
        v = values[i]
        w < 0 && throw(ArgumentError("weights must be non-negative, got $w"))
        w > capacity && continue
        if w == 0
            if v > 0
                @inbounds for j in 1:capacity
                    dp[j] += v
                end
            end
            continue
        end
        @inbounds begin
            for j in capacity:-1:(w+1)
                cand = dp[j-w] + v
                if cand > dp[j]
                    dp[j] = cand
                end
            end
            if v > dp[w]
                dp[w] = v
            end
        end
    end
    return @inbounds dp[capacity]
end

"""
    complete_pack!(capacity::Integer, weights::AbstractVector, values::AbstractVector, dp::AbstractVector)

This does complete/infinite (each item can be chosen infinite times) knapsack :
pack capacity = capacity
weight of each item = weights
value of each item = values
dp array is what the function works on
It returns the ans (dp[capacity])
```
julia> dp=zeros(Int,30)
julia> complete_pack!(20,[1,2,9],[1,3,20],dp)
43
```
"""
function complete_pack!(
    capacity::Integer,
    weights::AbstractVector,
    values::AbstractVector,
    dp::AbstractVector,
)
    capacity < 0 && throw(ArgumentError("capacity must be non-negative"))
    capacity == 0 && return zero(eltype(dp))
    if length(dp) < capacity
        throw(BoundsError(dp, 1:capacity))
    end
    for i in eachindex(weights, values)
        w = weights[i]
        v = values[i]
        w < 0 && throw(ArgumentError("weights must be non-negative, got $w"))
        w > capacity && continue
        if w == 0
            v > 0 && throw(
                ArgumentError(
                    "zero-weight item with positive value gives unbounded profit",
                ),
            )
            continue
        end
        @inbounds begin
            if v > dp[w]
                dp[w] = v
            end
            for j in (w+1):capacity
                cand = dp[j-w] + v
                if cand > dp[j]
                    dp[j] = cand
                end
            end
        end
    end
    return @inbounds dp[capacity]
end
