"""
naive_pattern_search(text, pattern)

Program to find the given pattern in the given text

# Arguments:
- 'text': A string to find the pattern
- 'pattern': A string to find in the given text

# Examples/Tests
```julia
julia> naive_pattern_search("ABCDEF", "DEF")
"DEF found at index: 3"

julia> naive_pattern_search("Hello world!", "eggs")
"No matches found"
```

# References:
(https://www.geeksforgeeks.org/naive-algorithm-for-pattern-searching/)
(https://www.tutorialspoint.com/Naive-Pattern-Searching)

# Contributors:
- [Laptop-Salad](https://github.com/Laptop-Salad)

"""

function naive_pattern_search(text::AbstractString, pattern::AbstractString)
    t_bytes = codeunits(text)
    p_bytes = codeunits(pattern)
    n = length(t_bytes)
    m = length(p_bytes)
    (m == 0 || m > n) && return "No matches found"

    @inbounds for index in 0:(n-m)
        matched = true
        for j in 1:m
            if p_bytes[j] != t_bytes[index+j]
                matched = false
                break
            end
        end
        if matched
            return string(pattern, " found at index: ", index)
        end
    end
    return "No matches found"
end
