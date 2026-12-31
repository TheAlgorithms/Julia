"""
    Special Pythagorean triplet

A Pythagorean triplet is a set of three natural numbers, a < b < c, for which,
a2 + b2 = c2

For example, 32 + 42 = 9 + 16 = 25 = 52.

There exists exactly one Pythagorean triplet for which a + b + c = 1000.
Find the product abc.

# Examples/Tests:
```julia
problem_009()   # returns 31875000
```

# Reference
- https://projecteuler.net/problem=9
- https://en.wikipedia.org/wiki/Pythagorean_triple#Generating_a_triple

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_009()
    #=
    By Euclid's formula, a + b + c = 2*k*m*(m + n) = 1000, so k*m*(m + n) = 500
    with m > n > 0 and k >= 1.
    =#
    target = 500
    for m in 2:isqrt(target)
        for n in 1:(m-1)
            denom = m * (m + n)
            denom > target && break
            if target % denom == 0
                k = target ÷ denom
                a = k * (m * m - n * n)
                b = 2 * k * m * n
                c = k * (m * m + n * n)
                if a > b
                    a, b = b, a
                end
                return a * b * c
            end
        end
    end
    error("No Pythagorean triplet found")
end
