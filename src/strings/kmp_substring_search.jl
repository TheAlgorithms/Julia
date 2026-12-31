"""
    GetIndexWithKMP(string::String, sub_string::String, ignore_case::Bool)::Int

Find if a string contain a given sub string with KMP Search, as an explanation might be too lengthy
As such, a detailed explanation can be found at https://towardsdatascience.com/pattern-search-with-the-knuth-morris-pratt-kmp-algorithm-8562407dba5b


Questions and answers
1. Why KMP instead of naive search?
- Given n = length of string , m = length of string P
- Then, the naive search will have time complexity O(mn) to find all occurrences of pattern P in S
- However, knuth-morris-pratt (KMP) algorithm will have tim complexity of O(m+n) to find all occurrences of pattern P in S
- Hence, KMP is more efficient than the naive approach


Example

```julia
GetIndexWithKMP("Hello I am Gervin", "Hello I am Gervin", false) # returns 1
GetIndexWithKMP("ABABDABACDABABCABAB", "ABABCABAB", false) # returns 11
GetIndexWithKMP("SeEms Like IgNOrE CaSe Work", "seems like ignore case work", true) # returns 1
```

Contributed By:- [Gervin Fung](https://github.com/GervinFung)
Note: This function will also allow ignoring cases also

"""

# by convention -1 will be returned if the string does not contain the sub-string given
# in this case, 0 will be returned for Julia with start index of 1
# reason is that -1 is for language with start index of 0
# Should be convenient for others as most programming language use -1 if the string does not contain the sub-string given
const NO_SUBSTRING_INDEX = 0
# 1 is the first index, unlike others, where 0 is the first index
# Should be convenient for others as most programming language use 0 as first index
const JULIA_FIRST_INDEX = 1

function create_suffic_array(
    pattern_length::Int,
    sub_string::AbstractString,
)::Vector{Int}
    # Longest Proper Prefix which is Suffix array (1-based)
    bytes = codeunits(sub_string)
    lps = ones(Int, pattern_length)
    pattern_length <= 1 && return lps

    index = JULIA_FIRST_INDEX
    i = 1 + JULIA_FIRST_INDEX

    @inbounds while i <= pattern_length
        if bytes[i] == bytes[index]
            lps[i] = index + 1
            index += 1
            i += 1
        elseif index != 1
            index = lps[index-1]
        else
            lps[i] = 1
            i += 1
        end
    end

    return lps
end

# this function will be used to obtain the byte index at which the substring was found
function get_index_with_kmp(
    string::AbstractString,
    sub_string::AbstractString,
    ignore_case::Bool,
)::Int
    str = ignore_case ? lowercase(string) : string
    pat = ignore_case ? lowercase(sub_string) : sub_string

    str_bytes = codeunits(str)
    pat_bytes = codeunits(pat)
    string_length = length(str_bytes)
    substring_length = length(pat_bytes)

    substring_length == 0 && return JULIA_FIRST_INDEX
    substring_length > string_length && return NO_SUBSTRING_INDEX

    lps = create_suffic_array(substring_length, pat)

    i = JULIA_FIRST_INDEX
    j = JULIA_FIRST_INDEX

    @inbounds while i <= string_length && j <= substring_length
        if str_bytes[i] == pat_bytes[j]
            i += 1
            j += 1
        elseif j != 1
            j = lps[j-1]
        else
            i += 1
        end
    end

    return j == substring_length + 1 ? i - j + 1 : NO_SUBSTRING_INDEX
end

# optional function that returns boolean if string does contain the sub-string given
function contain_substring_with_kmp(
    string::AbstractString,
    sub_string::AbstractString,
    ignore_case::Bool,
)::Bool
    return get_index_with_kmp(string, sub_string, ignore_case) !=
           NO_SUBSTRING_INDEX
end
