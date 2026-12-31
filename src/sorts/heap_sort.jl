"""
    idx_for(i::Int)  

Simple helper function for converting 0-based indices to Julia's 1-based indices.
"""
function idx_for(i::Int)
    return i + 1
end

"""
    heap_sort!(arr::Vector{T}, gt = >, N::Int = length(arr)) where {T}

Sort the given vector (in-place) using the Heapsort algorithm.

Heapsort consists of two stages:
  1. Building a (max) heap of the array
  2. Repeatedly extracting the largest element and inserting it at the front of the sorted part of the array

After the largest element has been extracted, the tree is updated to maintain the heap property via a "sifting" operation.

  Storing a heap in an array is pretty straightforward - for every node with index n, its children are stored at indices
  2n + 1 and 2n + 2 (for 0-based indices). Index 0 contains the root node.
  Since Julia's indices are 1-based, we need to change this a little bit. We're using a trivial helper function 
  idx_for to convert from 0-based to 1-based.

  See https://en.wikipedia.org/wiki/Heapsort for a complete explanation of Heapsort.

  Contributed By:- [Frank Schmitt](https://github.com/frankschmitt)
"""
function _sift_down!(
    arr::AbstractVector{T},
    parent::Int,
    n::Int,
    gt::F,
) where {T,F}
    @inbounds begin
        t = arr[parent]
        while (child = parent << 1) <= n
            child_val = arr[child]
            if child < n
                right_val = arr[child+1]
                if gt(right_val, child_val)
                    child += 1
                    child_val = right_val
                end
            end
            if gt(child_val, t)
                arr[parent] = child_val
                parent = child
            else
                break
            end
        end
        arr[parent] = t
    end
    return nothing
end

function heap_sort!(
    arr::AbstractVector{T},
    gt::F = >,
    N::Int = length(arr),
) where {T,F}
    if N < 0 || N > length(arr)
        throw(BoundsError(arr, 1:N))
    end
    N <= 1 && return nothing

    # Stage 1: build max-heap in O(N)
    for i in (N>>>1):-1:1
        _sift_down!(arr, i, N, gt)
    end

    # Stage 2: repeatedly move root to the end and restore heap
    @inbounds for n in N:-1:2
        arr[1], arr[n] = arr[n], arr[1]
        _sift_down!(arr, 1, n - 1, gt)
    end
    return nothing
end
