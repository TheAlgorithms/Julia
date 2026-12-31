"""
    linear_search(array, key)
A simple search of `array`, element per element until `key` is found.
"""
function linear_search(array, key)
    for i in eachindex(array)
        if @inbounds array[i] == key
            return i
        end
    end
    return -1
end
