"""
    bfs(graph::AbstractVector{<:AbstractVector{Int}}, source::Int = 1)

Breadth-first search is an algorithm for traversing or searching tree or graph data structures.
The algorithm starts at a given vertex and explores all vertices at the present depth before moving to the next "level".
This implementation returns the vertices in the order that they were traversed.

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
TheAlgorithms.Graph.bfs(graph, 4)

# output

6-element Vector{Int64}:
 4
 1
 2
 5
 3
 6
```

Contributed by: [Yannick Brenning](https://github.com/ybrenning)
"""
function bfs(graph::AbstractVector{<:AbstractVector{Int}}, source::Int = 1)
    n = length(graph)
    if source < 1 || source > n
        throw(BoundsError(graph, source))
    end
    visited = fill(false, n)
    result = Vector{Int}(undef, n)
    # Each vertex is enqueued at most once, so a flat buffer of size n suffices
    queue = Vector{Int}(undef, n)
    head = 1
    tail = 1

    queue[tail] = source
    visited[source] = true
    res_len = 0

    while head <= tail
        @inbounds curr_v = queue[head]
        head += 1
        res_len += 1
        @inbounds result[res_len] = curr_v

        for next_v in graph[curr_v]
            if !visited[next_v]
                tail += 1
                @inbounds queue[tail] = next_v
                visited[next_v] = true
            end
        end
    end

    resize!(result, res_len)
    return result
end
