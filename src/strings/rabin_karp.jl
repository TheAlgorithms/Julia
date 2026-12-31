"""
    rabin_karp(text, pattern)

# Brief:
    A function that finds all occurrences of a pattern in the given text.
    Instead of checking each character ot the pattern with each character block of the text,
    for each character block calculate the hash value, and only if that value matches hash value of the pattern,
    compare them character by character. These blocks are the same length as the pattern.

# Returns:
    A list with starting indices where the pattern was found

# References:
    https://www.geeksforgeeks.org/rabin-karp-algorithm-for-pattern-searching/

# Contributed by: [Nikola Mircic](https://github.com/Nikola-Mircic)
"""
function rabin_karp(text::AbstractString, pattern::AbstractString)
    indices = Int[]
    (isempty(pattern) || isempty(text)) && return indices

    txt_chars = collect(text)
    ptn_chars = collect(pattern)
    txt_len = length(txt_chars)
    ptn_len = length(ptn_chars)
    txt_len < ptn_len && return indices

    t_hash = 0
    p_hash = 0
    d = 256
    m_hash = 1_000_000_007
    pow = 1

    for _ in 1:(ptn_len-1)
        pow = (pow * d) % m_hash
    end

    @inbounds for i in 1:ptn_len
        t_hash = (t_hash * d + Int(txt_chars[i])) % m_hash
        p_hash = (p_hash * d + Int(ptn_chars[i])) % m_hash
    end

    @inbounds for i in 1:(txt_len-ptn_len+1)
        if p_hash == t_hash
            matched = true
            for j in 1:ptn_len
                if txt_chars[i+j-1] != ptn_chars[j]
                    matched = false
                    break
                end
            end
            if matched
                push!(indices, i)
            end
        end

        if i <= txt_len - ptn_len
            removed = (Int(txt_chars[i]) * pow) % m_hash
            t_hash =
                mod(d * (t_hash - removed) + Int(txt_chars[i+ptn_len]), m_hash)
        end
    end

    return indices
end
