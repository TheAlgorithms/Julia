"""
This can contain a maximum of `length(par)` parenting-relations
par is an array of `Int`, which is the index of the parent node.
"""
struct DisjointSet
    par::Vector{Int}
    rank::Vector{Int}
    function DisjointSet(size::Integer)
        if size < 0
            throw(DomainError(size, "DisjointSet size must be non-negative"))
        end
        return new(collect(1:size), zeros(Int, size))
    end
end

"""
Find the ancestor of node `x`.
"""
function find(set::DisjointSet, x::Int)::Int
    par = set.par
    root = x
    while par[root] != root
        root = par[root]
    end
    while par[x] != root
        next_x = par[x]
        par[x] = root
        x = next_x
    end
    return root
end

function Base.merge!(set::DisjointSet, x::Int, y::Int)
    rx = find(set, x)
    ry = find(set, y)
    rx == ry && return set

    if set.rank[rx] < set.rank[ry]
        set.par[rx] = ry
    elseif set.rank[rx] > set.rank[ry]
        set.par[ry] = rx
    else
        set.par[rx] = ry
        set.rank[ry] += 1
    end
    return set
end
