"""
    LCS(a, b)

# Brief:
    A function that finds the longest common subsequence of two strings a and b.

# For more informations:
    https://www.programiz.com/dsa/longest-common-subsequence

# Contributed by:- [Nikola Mircic](https://github.com/Nikola-Mircic)
"""

function LCS(a::AbstractString, b::AbstractString)
    (isempty(a) || isempty(b)) && return ""
    av = collect(a)
    bv = collect(b)
    na = length(av)
    nb = length(bv)

    # sol[i+1, j+1] is length of LCS for av[1:i] and bv[1:j]
    sol = zeros(Int, na + 1, nb + 1)

    @inbounds for j in 1:nb
        bj = bv[j]
        for i in 1:na
            if av[i] == bj
                sol[i+1, j+1] = sol[i, j] + 1
            else
                sol[i+1, j+1] = max(sol[i+1, j], sol[i, j+1])
            end
        end
    end

    lcs_len = @inbounds sol[na+1, nb+1]
    lcs_len == 0 && return ""
    buf = Vector{Char}(undef, lcs_len)
    pos = lcs_len

    i = na + 1
    j = nb + 1
    @inbounds while i > 1 && j > 1
        if sol[i, j] == sol[i, j-1]
            j -= 1
        elseif sol[i, j] == sol[i-1, j]
            i -= 1
        else
            buf[pos] = bv[j-1]
            pos -= 1
            i -= 1
            j -= 1
        end
    end

    return String(buf)
end
