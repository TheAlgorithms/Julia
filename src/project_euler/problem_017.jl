"""
    Number Letter Counts

If the numbers 1 to 5 are written out in words, then there are 3+3+5+4+4=19 letters used in total.
If all the numbers from 1 to 1000 inclusive were written out in words, how many letters would be used? 

# Examples/Tests:
```julia
problem_017()       # returns 21124
```

# Reference
- https://projecteuler.net/problem=17

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
const _PE17_UNITS = (3, 3, 5, 4, 4, 3, 5, 5, 4) # one..nine
const _PE17_TEENS = (3, 6, 6, 8, 8, 7, 7, 9, 8, 8) # ten..nineteen
const _PE17_TENS = (6, 6, 5, 5, 5, 7, 6, 6) # twenty..ninety

function problem_017()
    units_sum = sum(_PE17_UNITS) # 1..9
    teens_sum = sum(_PE17_TEENS) # 10..19
    tens_block = 10 * sum(_PE17_TENS) + 8 * units_sum # 20..99
    first_99 = units_sum + teens_sum + tens_block
    # 1..999: ten copies of 1..99, 100 copies of each leading digit + "hundred",
    # and 9 * 99 occurrences of "and"
    first_999 = 10 * first_99 + 100 * units_sum + 900 * 7 + 9 * 99 * 3
    return first_999 + 11 # + "one thousand"
end
