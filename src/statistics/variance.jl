"""
    variance(a)

Find the variance from a set of data.

# Arguments:
- `a`: holds the set of data

# Reference
    - According to Ronald E. Walpole, `variance` is used to measure the variability of a set of data. -- Introduction to Statistics by Ronald E. Walpole

# Contributors:
- [Aru Bhardwaj](https://github.com/arubhardwaj)
"""
function variance(a)
    n = length(a)
    avg = sum(a) / n
    ss = zero(real(avg))
    for xi in a
        ss += abs2(xi - avg)
    end
    return ss / (n - 1)
end
