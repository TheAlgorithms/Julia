"""
    coin_change(coins::Vector{Int}, amount::Int)

Given a vector `coins` of coin values, calculates the minimum number of coins that sums to `amount`.
It's considered that a unlimited number of coins for each value is available.

# Arguments:
- `coins`: the coins values available
- `amount`: the total amount that need to be summed to

# Examples
```jldoctest
julia> n_coins, coins = coin_change([1, 3, 4, 7], 13);

julia> n_coins
3

julia> coins
3-element Vector{Int64}:
 3
 3
 7

julia> n_coins, coins = coin_change([2, 4, 6], 23)
(-1, Int64[])

julia> n_coins
-1

julia> coins
Int64[]
```

# Contributors:
- [Gabriel Soares](https://github.com/gosoares)
"""
function coin_change(coins::AbstractVector{Int}, amount::Int)
    if amount < 0
        return -1, Int[]
    end
    if amount == 0
        return 0, Int[]
    end
    if isempty(coins)
        return -1, Int[]
    end

    g = 0
    for coin in coins
        if coin <= 0
            throw(ArgumentError("coin values must be positive, got $coin"))
        end
        g = gcd(g, coin)
    end
    if amount % g != 0
        return -1, Int[]
    end

    scaled_amount = amount ÷ g
    scaled_coins = g == 1 ? unique(coins) : unique(c ÷ g for c in coins)

    _INF = typemax(Int) - 1
    # S[v]: minimum number of coins that sums to `v-1`, `_INF` meaning impossible
    S = fill(_INF, scaled_amount + 1)
    # L[v]: last coin used to sum to `v-1`
    L = Vector{Int}(undef, scaled_amount + 1)

    @inbounds begin
        S[1] = 0 # 0 coins are used to sum to 0
        for coin in scaled_coins
            coin > scaled_amount && continue
            for v in (coin+1):(scaled_amount+1)
                prev = S[v-coin]
                if prev != _INF && prev + 1 < S[v]
                    S[v] = prev + 1
                    L[v] = coin
                end
            end
        end

        n_coins = S[end]
        n_coins == _INF && return -1, Int[]

        coins_used = Vector{Int}(undef, n_coins)
        v = scaled_amount + 1
        for k in 1:n_coins
            c = L[v]
            coins_used[k] = c * g
            v -= c
        end
    end

    return n_coins, coins_used
end
