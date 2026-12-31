"""
    reverse_complement(s::AbstractString)
Given: A DNA string s of length at most 1000 bp.

Return: The reverse complement s^c of s.
"""

function reverse_complement(s::AbstractString)
    bytes = codeunits(s)
    n = length(bytes)
    out = Vector{UInt8}(undef, n)
    @inbounds for i in 1:n
        b = bytes[n-i+1]
        out[i] = if b == UInt8('A')
            UInt8('T')
        elseif b == UInt8('T')
            UInt8('A')
        elseif b == UInt8('G')
            UInt8('C')
        elseif b == UInt8('C')
            UInt8('G')
        else
            throw(ArgumentError("invalid DNA nucleotide byte: $b"))
        end
    end
    return String(out)
end
