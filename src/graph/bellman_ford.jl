"""
    bellman_ford(graph::Vector{Tuple{Int, Int, Int}}, source::Int)

The Bellman-Ford algorithm is an algorithm which computes the shortest paths from a single source vertex to all other vertices in a weighted graph.
It is slower than Dijkstra's algorithm, which solves the same problem, but it is capable of handling graphs with negative edge weights.
Instead of greedily performing the relaxation on the vertices, Bellman-Ford simply relaxes all edges, and does this |V|-1 times.

# Arguments:
- `graph`: a directed, weighted graph
- `source`: the source vertex from which to begin the traversal

# Example
```jldoctest
graph = [
    (1, 2, 4), (1, 3, 2),
    (2, 3, 3), (2, 4, 2), (2, 5, 3),
    (3, 2, 1), (3, 4, 4), (3, 5, 5),
    (5, 4, -5)
]
bellman_ford(graph, 1)

# output

5-element Vector{Int64}:
 0
 3
 2
 1
 6
```

Contributed by: [Yannick Brenning](https://github.com/ybrenning)
"""
function bellman_ford(
    graph::AbstractVector{Tuple{Int,Int,Int}},
    source::Int = 1,
)
    if source < 1
        throw(BoundsError(1:source, source))
    end
    vertices = source
    for (src, dest, _) in graph
        if src < 1 || dest < 1
            throw(
                ArgumentError(
                    "vertex indices must be positive, got edge ($src, $dest)",
                ),
            )
        end
        vertices = max(vertices, src, dest)
    end

    distance = fill(typemax(Int), vertices)
    @inbounds distance[source] = 0

    # Relax the edges up to |V| - 1 times, exiting early on convergence
    converged = false
    @inbounds for _ in 1:(vertices-1)
        updated = false
        for (src, dest, weight) in graph
            d_src = distance[src]
            d_src == typemax(Int) && continue
            cand, ov = Base.add_with_overflow(d_src, weight)
            if ov
                weight < 0 && throw(OverflowError("distance underflow"))
                continue
            end
            if cand < distance[dest]
                distance[dest] = cand
                updated = true
            end
        end
        if !updated
            converged = true
            break
        end
    end

    # Detect reachable negative weight cycle
    if !converged
        @inbounds for (src, dest, weight) in graph
            d_src = distance[src]
            d_src == typemax(Int) && continue
            cand, ov = Base.add_with_overflow(d_src, weight)
            if ov
                weight < 0 && throw(
                    ErrorException("Graph contains a negative weight cycle"),
                )
                continue
            end
            if cand < distance[dest]
                throw(ErrorException("Graph contains a negative weight cycle"))
            end
        end
    end

    return distance
end
