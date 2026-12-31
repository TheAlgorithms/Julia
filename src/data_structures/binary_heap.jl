abstract type HeapType end
struct MinHeapType <: HeapType end
struct MaxHeapType <: HeapType end

"""
    BinaryHeap{T,HT}

A heap data structures implemented as a binary tree. It can be instantiated either as a `MinHeap` or
`MaxHeap`. In a `MinHeap` each element in the tree is smaller than its children, and similarly, in a
`MaxHeap` each element is greater than its children, this is called "Heap Property".

One of the most common usage of the Heaps is as a Priority Queue. Note that the element with highest
priority will always be at the root of the tree.

In this implementation, the tree is store in a `Vector` where the first element (`index = 1`) is the
root and for all elements, it's children will be at `index * 2` and `index * 2 + 1`. The methods are
implemented just once for both min and max heap, and it relies on the multiple dispatch of the
`isbefore` function that will depend on the heap type.

# Functions:
- `MinHeap{T}`/`MaxHeap{T}`: constructors
- `push!(heap, elements...)`: push elements into the heap
- `top(heap)`: get the top element (smaller in a `MinHeap`, greater in a `MaxHeap`)
- `pop!(heap)`: get top element and remove it from the heap
- `isempty(heap)`: wheter theres no elemets in the heap
- `length(heap)`: how many elements are in the heap

# Example
```jldoctest
heap = MinHeap{Int}()
push!(heap, 4, 2, 3, 1, 5)
while !isempty(heap)
    println(pop!(heap))
end

# output

1
2
3
4
5
```

# Complexities:
- Space: O(n)
- Get top element: O(1)
- Push a element: O(log n)
- Pop a element: O(log n)
- Get number of elements: O(1)

Contributed By: [Gabriel Soares](https://github.com/gosoares)
"""
struct BinaryHeap{T,HT<:HeapType}
    tree::Vector{T}

    BinaryHeap{T,HT}() where {T,HT} = new{T,HT}(T[])
end

# type aliases for max and min heaps
const MinHeap{T} = BinaryHeap{T,MinHeapType}
const MaxHeap{T} = BinaryHeap{T,MaxHeapType}

"""
    isbefore(heap, x, y)

Whether `x` comes before `y` in the `heap` ordering.
"""
isbefore(::MinHeap{T}, x::T, y::T) where {T} = isless(x, y)
isbefore(::MaxHeap{T}, x::T, y::T) where {T} = isless(y, x)

function Base.push!(heap::BinaryHeap{T}, els...) where {T}
    tree = heap.tree

    @inbounds for raw_el in els
        el = convert(T, raw_el)
        push!(tree, el)

        # Hole-sift up to halve writes compared to repeated swaps
        check = length(tree)
        while check > 1
            parent = check >>> 1
            parent_val = tree[parent]
            if isbefore(heap, el, parent_val)
                tree[check] = parent_val
                check = parent
            else
                break
            end
        end
        tree[check] = el
    end

    return heap
end

function Base.pop!(heap::BinaryHeap)
    isempty(heap) && throw(ArgumentError("heap must be non-empty"))

    tree = heap.tree
    @inbounds el = tree[1]
    last_el = pop!(tree)
    n = length(tree)
    n == 0 && return el

    # Hole-sift down to halve writes compared to repeated swaps
    check = 1
    @inbounds while (c = check << 1) <= n
        child_val = tree[c]
        if c < n
            right_val = tree[c+1]
            if isbefore(heap, right_val, child_val)
                c += 1
                child_val = right_val
            end
        end

        if isbefore(heap, child_val, last_el)
            tree[check] = child_val
            check = c
        else
            break
        end
    end
    @inbounds tree[check] = last_el

    return el
end

top(heap::BinaryHeap) = heap.tree[begin]
Base.isempty(heap::BinaryHeap) = isempty(heap.tree)
Base.length(heap::BinaryHeap) = length(heap.tree)
