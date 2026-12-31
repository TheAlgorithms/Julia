"""
    gauss_jordan(A::AbstractMatrix{T}) where T<:Number

Gaussian elimination, also known as row reduction, is an algorithm for solving systems of linear equations. 
It consists of a sequence of operations performed on the corresponding matrix of coefficients. 
This method can also be used to compute the rank of a matrix, the determinant of a square matrix, and the inverse of an invertible matrix.
https://en.wikipedia.org/wiki/Gaussian_elimination

# Examples/Tests
```julia
julia> M1 = [1 2 3; 4 5 6];
julia> M2 = [1 2 3; 4 8 12];

julia> @test gauss_jordan(M1) == [1 0 -1; 0 1 2]        # Test Passed
julia> @test_throws AssertionError gauss_jordan(M2)     # Test Passed - Thrown: AssertionError
```     

# Contributed By:- [AugustoCL](https://github.com/AugustoCL)
"""
function gauss_jordan(A::AbstractMatrix{T}) where {T<:Number}
    F = float(T)
    M = Matrix{F}(A)
    m, n = size(M)
    @assert m <= n "Must insert a non-singular matrix or a system matrix [A b]"
    (m == 0 || n == 0) && return M

    # Scale singularity tolerance to matrix magnitude
    max_entry = zero(real(F))
    @inbounds for x in M
        ax = abs(x)
        ax > max_entry && (max_entry = ax)
    end
    tol = eps(real(F)) * max(m, n) * max_entry

    # Gauss-Jordan elimination with partial pivoting and in-place scalar loops
    @inbounds for i in 1:m
        pivot_row = i
        pivot_abs = abs(M[i, i])
        for r in (i+1):m
            cand_abs = abs(M[r, i])
            if cand_abs > pivot_abs
                pivot_abs = cand_abs
                pivot_row = r
            end
        end

        @assert pivot_abs > tol "Must insert a non-singular matrix"

        if pivot_row != i
            for col in i:n
                M[i, col], M[pivot_row, col] = M[pivot_row, col], M[i, col]
            end
        end

        pivot = M[i, i]
        inv_pivot = inv(pivot)
        M[i, i] = one(F)
        for col in (i+1):n
            M[i, col] *= inv_pivot
        end

        for j in 1:m
            j == i && continue
            factor = M[j, i]
            iszero(factor) && continue
            M[j, i] = zero(F)
            for col in (i+1):n
                M[j, col] -= factor * M[i, col]
            end
        end
    end

    return M
end
