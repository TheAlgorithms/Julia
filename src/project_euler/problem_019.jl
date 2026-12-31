"""
    Counting Sundays

How many Sundays fell on the first of the month during the twentieth century (1 Jan 1901 to 31 Dec 2000)?

# Input parameters:
- `start_year` : start from 1st January of start_year
- `end_year` : check till 31st December of end_year

# Examples/Tests:
```julia
problem_019(1901, 2000)     # returns 171
problem_019(1901, 2200)     # returns 515
problem_019(2020, 2023)     # returns 6
problem_019(-1, 2023)       # throws DomainError
```

# Reference
- https://projecteuler.net/problem=19

Contributed by: [Praneeth Jain](https://www.github.com/PraneethJain)
"""
const _DAYS_IN_MONTH = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31)
const _SUNDAYS_PER_400_YEARS = 688

function problem_019(start_year::Integer, end_year::Integer)
    if start_year <= 0 || end_year <= 0
        throw(
            DomainError(
                (start_year, end_year),
                "years must be positive integers",
            ),
        )
    end
    start_year > end_year && return 0

    span = end_year - start_year + 1
    cycles, rem_years = divrem(span, 400)
    res = cycles * _SUNDAYS_PER_400_YEARS
    rem_years == 0 && return res

    cur_day = zeller_congruence(1, 1, start_year)
    rem_end = start_year + rem_years - 1
    for year in start_year:rem_end
        leap = year % 400 == 0 || (year % 100 != 0 && year % 4 == 0)
        for (month_index, num_days) in enumerate(_DAYS_IN_MONTH)
            # Check the 1st of the current month before advancing to the next
            res += (cur_day == 0)
            days = (month_index == 2 && leap) ? 29 : num_days
            cur_day = (cur_day + days) % 7
        end
    end

    return res
end

"""
    Zeller's Congruence

Given a date, returns the day of the week

0 => Sunday 1 => Monday, 2 => Tuesday, ... , 6 => Saturday

# Input parameters:
- `day` : day of the month
- `month` : month of the year (1 indexed)
- `year` : year

# Reference
- https://en.wikipedia.org/wiki/Zeller%27s_congruence
"""
function zeller_congruence(day::Integer, month::Integer, year::Integer)
    q = Int(day)
    m = Int(month)
    y = Int(year)
    if m <= 2
        m += 12 # January and February are counted as months 13 and 14 of y - 1
        y -= 1
    end
    K = mod(y, 100)
    J = fld(y, 100)

    h = q + (13 * (m + 1)) ÷ 5 + K + K ÷ 4 + J ÷ 4 + 5 * J
    return mod(h - 1, 7)
end
