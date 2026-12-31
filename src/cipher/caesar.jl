"""
    caesar(rot, s)

Program to implement rotational cipher for the given sentence. A full description of the algorithm can be found on [wikipedia](https://en.wikipedia.org/wiki/Caesar_cipher)

# Arguments:
- `rot`: The number of rotations needed.
- `s` : The sentence needed to rotate

# Examples/Tests 
```julia
julia> caesar(13,"abcdefghijklmnopqrstuvwxyz")
nopqrstuvwxyzabcdefghijklm

julia> caesar(5,"omg")
trl

julia> caesar(0,"hello")
hello

```

# Algorithm: 

```julia

if r >= 'a' && r <= 'z'
    v = ((r - 'a') + rot) % 26
    return v + 'a'
end
if r >= 'A' && r <= 'Z'
    v = ((r - 'A') + rot) % 26
    return v + 'A'
end
return r

```

# References:
https://en.wikipedia.org/wiki/Caesar_cipher

```

# Contributed by:- [Ihjass Thasbekha](https://github.com/Ihjass)
"""
function caesar(rot::Integer, c::Char)
    shift = Int(mod(rot, 26))
    if 'a' <= c <= 'z'
        v = (c - 'a') + shift
        v >= 26 && (v -= 26)
        return 'a' + v
    end
    if 'A' <= c <= 'Z'
        v = (c - 'A') + shift
        v >= 26 && (v -= 26)
        return 'A' + v
    end
    return c
end

function caesar(rot::Integer, s::AbstractString)
    shift = Int(mod(rot, 26))
    io = IOBuffer()
    sizehint!(io, ncodeunits(s))
    for r in s
        if 'a' <= r <= 'z'
            v = (r - 'a') + shift
            v >= 26 && (v -= 26)
            write(io, 'a' + v)
        elseif 'A' <= r <= 'Z'
            v = (r - 'A') + shift
            v >= 26 && (v -= 26)
            write(io, 'A' + v)
        else
            write(io, r)
        end
    end
    return String(take!(io))
end
