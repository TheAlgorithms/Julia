"""
    count_nucleotides(s::AbstractString)
Given: A DNA string s

of length at most 1000 nt.

Return: Four integers (separated by spaces) counting the respective number of times that the symbols 'A', 'C', 'G', and 'T' occur in s
"""
function count_nucleotides(s::AbstractString)
    a = 0
    c = 0
    g = 0
    t = 0
    for b in codeunits(s)
        if b == UInt8('A')
            a += 1
        elseif b == UInt8('C')
            c += 1
        elseif b == UInt8('G')
            g += 1
        elseif b == UInt8('T')
            t += 1
        end
    end
    return string(a, ' ', c, ' ', g, ' ', t)
end
