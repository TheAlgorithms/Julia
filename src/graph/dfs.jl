"""
    dfs(graph::AbstractVector{<:AbstractVector{Int}}, source::Int = 1)

Depth-first search is an algorithm for traversing or searching tree or graph data structures.
The algorithm starts at a given vertex and explores as far as possible along each branch before backtracking.
This implementation returns the vertices in the order that they were traversed (marking vertices visited when pushed).

# Arguments:
- `graph`: a directed, unweighted graph
- `source`: the source vertex from which to begin the traversal

# Example
```jldoctest
graph = [
    [2, 3, 6], 
    [3, 4],
    [4],
    [1, 2, 5],
    [2],
    [1, 5]
]
dfs(graph, 6)

# output

6-element Vector{Int64}:
 6
 5
 2
 4
 3
 1
```

Contributed by: [Yannick Brenning](https://github.com/ybrenning)
"""
function dfs(graph::AbstractVector{<:AbstractVector{Int}}, source::Int = 1)
    n = length(graph)
    if source < 1 || source > n
        throw(BoundsError(graph, source))
    end
    visited = fill(false, n)
    result = Vector{Int}(undef, n)
    stack = Vector{Int}()
    sizehint!(stack, n)
    push!(stack, source)
    visited[source] = true
    res_len = 0

    while !isempty(stack)
        curr_v = pop!(stack)
        res_len += 1
        @inbounds result[res_len] = curr_v

        for next_v in graph[curr_v]
            if !visited[next_v]
                push!(stack, next_v)
                visited[next_v] = true
            end
        end
    end
    resize!(result, res_len)
    return result
end
