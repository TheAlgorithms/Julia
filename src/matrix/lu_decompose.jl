"""
    lu_decompose(mat)
Decomposes a `n x n` non singular matrix into a lower triangular matrix (L) and an upper triangular matrix (U)
"""
function lu_decompose(mat::AbstractMatrix)
    n, m = size(mat)
    if n != m
        throw(DomainError(mat, "The matrix should be a square matrix."))
    end
    T = float(eltype(mat))
    L = zeros(T, n, n)
    U = zeros(T, n, n)

    @inbounds for i in 1:n
        for j in i:n
            s = zero(T)
            for k in 1:(i-1)
                s += L[i, k] * U[k, j]
            end
            U[i, j] = mat[i, j] - s
        end

        L[i, i] = one(T)
        pivot = U[i, i]
        for k in (i+1):n
            s = zero(T)
            for j in 1:(i-1)
                s += L[k, j] * U[j, i]
            end
            L[k, i] = (mat[k, i] - s) / pivot
        end
    end

    return L, U
end
