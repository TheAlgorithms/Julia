"""
atbash_encode(input)

Program to implement atbash cipher for the given sentence.A full description of the algorithm can be found on [wikipedia](https://en.wikipedia.org/wiki/Atbash)

# Arguments:
- `input` : The sentence needed to rotate

# Examples/Tests 
```julia
julia> atbash_encode("test")
gvhg

julia> atbash_encode("abcdefghijklmnopqrstuvwxyz")
"zyxwv utsrq ponml kjihg fedcb a"

julia> atbash_encode("hello")
svool

```

# Algorithm: 

```julia

for r in input
    part *= xform(r)
    if length(part) >= 5
      push!(parts, part)
      part = ""
    end
  end
  if part != ""
    push!(parts, part)
  end
  return join(parts, " ")

```

# References:
https://en.wikipedia.org/wiki/Atbash

```

# Contributed by:- [Ihjass Thasbekha](https://github.com/Ihjass)
"""
function atbash_encode(input::AbstractString)
    io = IOBuffer()
    n = ncodeunits(input)
    sizehint!(io, n + n ÷ 5)
    group_len = 0
    for c in input
        r = lowercase(c)
        if 'a' <= r <= 'z'
            out = 'z' - (r - 'a')
        elseif '0' <= r <= '9'
            out = r
        else
            continue
        end
        if group_len == 5
            write(io, ' ')
            group_len = 0
        end
        write(io, out)
        group_len += 1
    end
    return String(take!(io))
end
