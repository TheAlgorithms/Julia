"""
For greedy algorithm, it will take the element based on the optimal value in the array at each loop in the function

This does 0-1 (each item can be chosen only once) knapsack :
pack capacity = capacity
weight of each item = weights
value of each item = values

Each loop the function will find the highest value in the array and check if the capacity is enough to store it, if enough then 
the value will be added into the total_max_value. 
After that the highest current value will be deleted.

```
julia> zero_one_pack!(20,[1,3,11],[2,5,30])
37
```
"""
function zero_one_pack!(
    capacity::Integer,
    weights::AbstractVector,
    values::AbstractVector,
)
    capacity < 0 && throw(ArgumentError("capacity must be non-negative"))
    if length(weights) != length(values)
        throw(
            DimensionMismatch(
                "weights and values must have the same length",
            ),
        )
    end
    total_max_value = zero(eltype(values))
    (capacity == 0 || isempty(values)) && return total_max_value

    order = sortperm(values; rev = true)
    @inbounds for idx in order
        v = values[idx]
        v <= 0 && break
        w = weights[idx]
        w < 0 && throw(ArgumentError("weights must be non-negative, got $w"))
        if capacity >= w
            total_max_value += v
            capacity -= w
            capacity == 0 && break
        end
    end
    return total_max_value
end

"""
This does complete/infinite (each item can be chosen infinite times) knapsack :
pack capacity = capacity
weight of each item = weights
value of each item = values

Greedy heuristic: processes items in descending order of value without mutating
inputs, taking as many copies of the current item as fit in the remaining capacity.
Note: greedy by value is not guaranteed to be optimal for general unbounded knapsack;
use the 4-argument DP `complete_pack!` for guaranteed optimal results.

```
julia> complete_pack!(20,[1,2,9],[1,3,20])
43
```
"""
function complete_pack!(
    capacity::Integer,
    weights::AbstractVector,
    values::AbstractVector,
)
    capacity < 0 && throw(ArgumentError("capacity must be non-negative"))
    if length(weights) != length(values)
        throw(
            DimensionMismatch(
                "weights and values must have the same length",
            ),
        )
    end
    total_max_value = zero(eltype(values))
    (capacity == 0 || isempty(values)) && return total_max_value

    order = sortperm(values; rev = true)
    @inbounds for idx in order
        v = values[idx]
        v <= 0 && break
        w = weights[idx]
        w < 0 && throw(ArgumentError("weights must be non-negative, got $w"))
        if w == 0
            throw(
                ArgumentError(
                    "zero-weight item with positive value gives unbounded profit",
                ),
            )
        end
        if capacity >= w
            cnt = capacity ÷ w
            total_max_value += cnt * v
            capacity -= cnt * w
            capacity == 0 && break
        end
    end
    return total_max_value
end
