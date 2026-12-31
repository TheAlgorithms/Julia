"""
    encrypt_vigenere(text, key)

Encrypts a plaintext message using the Vigenere cipher.

# Arguments
- `text`: the plaintext message to encrypt
- `key`: the keyword used for encryption

# Examples
```julia-repl
julia> encrypt_vigenere("Hello, World!", "key")
Rijvs, Uyvjn!
```
"""
function _vigenere(text::AbstractString, key::AbstractString, sign::Int)
    if isempty(key)
        throw(ArgumentError("key must not be empty"))
    end
    shifts = Int[]
    sizehint!(shifts, length(key))
    for c in key
        if 'A' <= c <= 'Z'
            push!(shifts, c - 'A')
        elseif 'a' <= c <= 'z'
            push!(shifts, c - 'a')
        else
            throw(ArgumentError("key must contain only ASCII letters"))
        end
    end

    key_len = length(shifts)
    key_index = 1
    io = IOBuffer()
    sizehint!(io, ncodeunits(text))
    for symbol in text
        if 'A' <= symbol <= 'Z'
            @inbounds v = (symbol - 'A') + sign * shifts[key_index]
            v >= 26 && (v -= 26)
            v < 0 && (v += 26)
            write(io, 'A' + v)
            key_index = key_index == key_len ? 1 : key_index + 1
        elseif 'a' <= symbol <= 'z'
            @inbounds v = (symbol - 'a') + sign * shifts[key_index]
            v >= 26 && (v -= 26)
            v < 0 && (v += 26)
            write(io, 'a' + v)
            key_index = key_index == key_len ? 1 : key_index + 1
        else
            write(io, symbol)
        end
    end
    return String(take!(io))
end

function encrypt_vigenere(text::AbstractString, key::AbstractString)::String
    return _vigenere(text, key, 1)
end

"""
    decrypt_vigenere(text, key)

Decrypts a plaintext message using the Vigenere cipher.

# Arguments
- `text`: the ciphertext message to decrypt
- `key`: the keyword used for decryption

# Examples
```julia-repl
julia> decrypt_vigenere("Rijvs, Uyvjn!", "key")
Hello, World!
```
"""
function decrypt_vigenere(text::AbstractString, key::AbstractString)::String
    return _vigenere(text, key, -1)
end
