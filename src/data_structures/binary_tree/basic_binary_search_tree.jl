"""
array-based binary search tree
left tree values < root value < right tree values
"""
abstract type AbstractBinarySearchTree_arr <: AbstractBinaryTree_arr end
function Base.findfirst(
    value::T,
    tree::Tree,
    place::Int = tree.root,
) where {T,Tree<:AbstractBinarySearchTree_arr}
    while place != 0
        cur = tree.val[place]
        if isless(value, cur)
            place = tree.lch[place]
        elseif isless(cur, value)
            place = tree.rch[place]
        elseif cur == value
            return place
        else
            return nothing
        end
    end
    return nothing
end
