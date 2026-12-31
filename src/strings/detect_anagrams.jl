"""
    detect_anagrams(subject, candidates)
A function that checks if a list of words
is an [Anagram](https://en.wikipedia.org/wiki/Anagram) or not of a subject word.

is the original word = subject
is list of words to be compared if they are an anagram of `subject` = candidates

```
julia> subject = "listen"
julia> candidates = ["inlets", "enlists", "google", "banana"]
julia> detect_anagrams(subject, candidates)
1-element Vector{String}:
 "inlets"
```

Contributed By:- [Soc V. E.](https://github.com/ReneganRonin)
Based on my exercism's Julia track problem solution on [Anagrams](https://exercism.io/my/solutions/0a1d39faa5694624b7750be3ebf6c974).

Instructions:

An anagram is a rearrangement of letters to form a new word. Given a word and a list of candidates, select the sublist of anagrams of the given word.
Given "listen" and a list of candidates like "enlists" "google" "inlets" "banana" the program should return a list containing "inlets".

Inspired by the [Extreme Startup game](https://github.com/rchatley/extreme_startup)
"""
function _char_counts!(counts::Dict{Char,Int}, s::AbstractString)
    empty!(counts)
    for c in s
        counts[c] = get(counts, c, 0) + 1
    end
    return counts
end

function detect_anagrams(subject, candidates)
    sub_lower = lowercase(subject)
    sub_len = length(sub_lower)
    sub_counts = _char_counts!(Dict{Char,Int}(), sub_lower)
    cand_counts = Dict{Char,Int}()
    result = eltype(candidates)[]

    for word in candidates
        w_lower = lowercase(word)
        if length(w_lower) == sub_len && w_lower != sub_lower
            _char_counts!(cand_counts, w_lower)
            if cand_counts == sub_counts
                push!(result, word)
            end
        end
    end
    return result
end
