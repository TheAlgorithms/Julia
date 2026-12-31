"""
    is_palindrome(s)
Check whether a given string is a palindrome (case-insensitive).

Arguments:
 - `s`: a string
"""
function is_palindrome(s::AbstractString)
    isempty(s) && return true
    i = firstindex(s)
    j = lastindex(s)
    while i < j
        lowercase(s[i]) == lowercase(s[j]) || return false
        i = nextind(s, i)
        j = prevind(s, j)
    end
    return true
end
