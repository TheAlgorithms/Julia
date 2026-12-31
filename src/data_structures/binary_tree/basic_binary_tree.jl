abstract type AbstractBinaryTree end
"""
array-based binary tree
"""
abstract type AbstractBinaryTree_arr <: AbstractBinaryTree end
mutable struct BinaryTree{T} <: AbstractBinaryTree_arr
    n::Int
    root::Int
    par::Vector{Int}
    lch::Vector{Int}
    rch::Vector{Int}
    val::Vector{T}
end
function BinaryTree{T}(size::Int, rootval::T) where {T}
    if size < 1
        throw(ArgumentError("tree capacity must be at least 1, got $size"))
    end
    x = BinaryTree{T}(
        1,
        1,
        zeros(Int, size),
        zeros(Int, size),
        zeros(Int, size),
        Vector{T}(undef, size),
    )
    x.val[1] = rootval
    return x
end

function Base.insert!(tree::BinaryTree{T}, from::Int, value, place::Bool) where {T}
    if from < 1 || from > tree.n
        throw(BoundsError(tree.val, from))
    end
    if tree.n >= length(tree.val)
        throw(BoundsError(tree.val, tree.n + 1))
    end
    if place ? tree.rch[from] != 0 : tree.lch[from] != 0
        throw(
            ArgumentError(
                "node $from already has a $(place ? "right" : "left") child",
            ),
        )
    end
    converted = convert(T, value)
    next_idx = tree.n + 1
    tree.val[next_idx] = converted
    tree.par[next_idx] = from
    if place
        tree.rch[from] = next_idx
    else
        tree.lch[from] = next_idx
    end
    tree.n = next_idx
    return converted
end

function Base.insert!(tree::BinaryTree, from::Int, value)
    if tree.lch[from] == 0
        insert!(tree, from, value, false)
    elseif tree.rch[from] == 0
        insert!(tree, from, value, true)
    else
        return false
    end
    return true
end

# for AbstractBinaryTree_arr
function isleaf(
    tree::Tree,
    from::Int,
)::Bool where {Tree<:AbstractBinaryTree_arr}
    return tree.lch[from] == 0 && tree.rch[from] == 0
end

function ch(
    tree::Tree,
    from::Int,
    select::Bool,
) where {Tree<:AbstractBinaryTree_arr}
    if select
        return tree.rch[from]
    else
        return tree.lch[from]
    end
end

function set_ch(
    tree::Tree,
    from::Int,
    select::Bool,
    value::Int,
) where {Tree<:AbstractBinaryTree_arr}
    if select
        tree.rch[from] = value
    else
        tree.lch[from] = value
    end
    return tree
end

function height(
    tree::Tree,
    from::Int = tree.root,
) where {Tree<:AbstractBinaryTree_arr}
    count = 0
    if tree.lch[from] != 0
        count = height(tree, tree.lch[from]) + 1
    end
    if tree.rch[from] != 0
        count = max(height(tree, tree.rch[from]) + 1, count)
    end
    return count
end

function depth(tree::Tree, from::Int) where {Tree<:AbstractBinaryTree_arr}
    count = 0
    while from != tree.root
        count += 1
        from = tree.par[from]
    end
    return count
end

function left(
    tree::Tree,
    from::Int = tree.root,
) where {Tree<:AbstractBinaryTree_arr}
    while tree.lch[from] != 0
        from = tree.lch[from]
    end
    return from
end

function right(
    tree::Tree,
    from::Int = tree.root,
) where {Tree<:AbstractBinaryTree_arr}
    while tree.rch[from] != 0
        from = tree.rch[from]
    end
    return from
end
