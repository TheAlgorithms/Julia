"""
    Largest product in a series

The four adjacent digits in the 1000-digit number that have the greatest product are 9 × 9 × 8 × 9 = 5832.

Find the thirteen adjacent digits in the 1000-digit number that have the greatest product. What is the value of this product?

# Input parameters:
- `num_str` : The number to find the greatest product in, in string form.
- `n` : Number of consecutive numbers to find the product of.

# Examples/Tests:
```julia
num_str = "7316717653133062491922511967442657474235534919493496983520312774506326239578318016984801869478851843858615607891129494954595017379583319528532088055111254069874715852386305071569329096329522744304355766896648950445244523161731856403098711121722383113622298934233803081353362766142828064444866452387493035890729629049156044077239071381051585930796086670172427121883998797908792274921901699720888093776657273330010533678812202354218097512545405947522435258490771167055601360483958644670632441572215539753697817977846174064955149290862569321978468622482839722413756570560574902614079729686524145351004748216637048440319989000889524345065854122758866688116427171479924442928230863465674813919123162824586178664583591245665294765456828489128831426076900422421902267105562632111110937054421750694165896040807198403850962455444362981230987879927244284909188845801561660979191338754992005240636899125607176060588611646710940507754100225698315520005593572972571636269561882670428252483600823257530420752963450"
problem_008("1234", 2)      # returns 12
problem_008(num_str, 4)     # returns 5832    
problem_008(num_str, 13)    # returns 23514624000
problem_008("12345", 6)     # throws DomainError
```

# Reference
- https://projecteuler.net/problem=8

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
function problem_008(num_str::AbstractString, n::Int)
    bytes = codeunits(num_str)
    len = length(bytes)
    if n < 1 || n > len
        throw(
            DomainError(
                n,
                "n must be between 1 and the number of digits ($len)",
            ),
        )
    end

    if n <= 19
        # Sliding window in Int64 (9^19 fits in Int64)
        win_prod = Int64(1)
        zeros_in_win = 0
        @inbounds for i in 1:n
            b = bytes[i]
            (0x30 <= b <= 0x39) ||
                throw(ArgumentError("input must contain only ASCII digits"))
            d = Int64(b - 0x30)
            if d == 0
                zeros_in_win += 1
            else
                win_prod *= d
            end
        end
        max_prod = zeros_in_win == 0 ? win_prod : Int64(0)
        @inbounds for i in (n+1):len
            b_in = bytes[i]
            (0x30 <= b_in <= 0x39) ||
                throw(ArgumentError("input must contain only ASCII digits"))
            d_in = Int64(b_in - 0x30)
            if d_in == 0
                zeros_in_win += 1
            else
                win_prod *= d_in
            end
            d_out = Int64(bytes[i-n] - 0x30)
            if d_out == 0
                zeros_in_win -= 1
            else
                win_prod ÷= d_out
            end
            if zeros_in_win == 0 && win_prod > max_prod
                max_prod = win_prod
            end
        end
        return max_prod
    end

    # Use BigInt sliding window when 9^n can exceed Int64
    win_prod_big = one(BigInt)
    zeros_in_win = 0
    @inbounds for i in 1:n
        b = bytes[i]
        (0x30 <= b <= 0x39) ||
            throw(ArgumentError("input must contain only ASCII digits"))
        d = Int(b - 0x30)
        if d == 0
            zeros_in_win += 1
        else
            win_prod_big *= d
        end
    end
    max_prod_big = zeros_in_win == 0 ? copy(win_prod_big) : zero(BigInt)
    @inbounds for i in (n+1):len
        b_in = bytes[i]
        (0x30 <= b_in <= 0x39) ||
            throw(ArgumentError("input must contain only ASCII digits"))
        d_in = Int(b_in - 0x30)
        if d_in == 0
            zeros_in_win += 1
        else
            win_prod_big *= d_in
        end
        d_out = Int(bytes[i-n] - 0x30)
        if d_out == 0
            zeros_in_win -= 1
        else
            win_prod_big ÷= d_out
        end
        if zeros_in_win == 0 && win_prod_big > max_prod_big
            max_prod_big = copy(win_prod_big)
        end
    end
    return max_prod_big
end
