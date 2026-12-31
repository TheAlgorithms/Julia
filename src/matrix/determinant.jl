"""
    determinant(mat)

Given a square matrix, calculate its determinant using Gaussian elimination with
partial pivoting (equivalent to PLU decomposition).

det(A) = (-1)^s * det(U), where s is the number of row swaps and U is upper
triangular, so det(U) is the product of U's diagonal entries.
"""
function determinant(mat::AbstractMatrix)
    n, m = size(mat)
    if n != m
        throw(DomainError(mat, "The matrix should be a square matrix."))
    end
    T = float(eltype(mat))
    n == 0 && return one(T)

    A = Matrix{T}(mat)
    det_val = one(T)

    @inbounds for i in 1:n
        # Partial pivoting avoids division by zero and improves stability
        pivot_row = i
        pivot_abs = abs(A[i, i])
        for r in (i+1):n
            cand_abs = abs(A[r, i])
            if cand_abs > pivot_abs
                pivot_abs = cand_abs
                pivot_row = r
            end
        end

        pivot_val = A[pivot_row, i]
        iszero(pivot_val) && return zero(T)

        if pivot_row != i
            for col in i:n
                A[i, col], A[pivot_row, col] = A[pivot_row, col], A[i, col]
            end
            det_val = -det_val
        end

        det_val *= pivot_val
        inv_pivot = inv(pivot_val)
        # Column-major update: eliminate entries below the pivot
        for col in (i+1):n
            a_icol = A[i, col]
            for r in (i+1):n
                A[r, col] -= (A[r, i] * inv_pivot) * a_icol
            end
        end
    end

    return det_val
end
