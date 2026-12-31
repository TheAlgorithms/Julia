"""
ispangram(input)

Program to determine the sentence is pangram or not.The program will return true if it is pangram and false if it is not.A full description of the algorithm can be found on [exercism](https://exercism.org/tracks/julia/exercises/pangram)

# Arguments:
- `input`: The sentence to find if its pangram or not.

# Examples/Tests 
```julia
julia> ispangram("Pack my box with five dozen liquor jugs")
true

julia> ispangram("The quick brown fox jumps over the lazy dog")
true

julia> ispangram("hello world!!!")
false

```

# Algorithm: 

```julia

for letter in input
    if 'A' <= letter <= 'Z'
        x &= ~(1<<(letter-'A'))
    elseif 'a' <= letter <= 'z'
        x &= ~(1<<(letter-'a'))
    end
    x == 0 && return true
end

```

# References:
(https://exercism.org/tracks/julia/exercises/pangram)

# Contributed by:- [Ihjass Thasbekha](https://github.com/Ihjass)
"""
function ispangram(input::AbstractString)
    x = UInt32(0x03ffffff)
    for b in codeunits(input)
        if 0x41 <= b <= 0x5a
            x &= ~(UInt32(1) << (b - 0x41))
        elseif 0x61 <= b <= 0x7a
            x &= ~(UInt32(1) << (b - 0x61))
        end
        x == 0 && return true
    end
    return false
end
