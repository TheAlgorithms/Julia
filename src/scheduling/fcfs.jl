"""
    fcfs(n, process_id, burst_time)

Implementation of first come first served scheduling algorithm

# Output
Tuple of vectors (process_id, burst_time, waiting_time, turnaround_time, avg_waiting_time, avg_turnaround_time)

# Example

```julia
n = 3 # number of processes
process_id = Any[1, 2, 3] # process ids
burst_times = Any[3, 4, 5] # burst times
fcfs(n, process_id, burst_times)
```
# Reference

https://en.wikipedia.org/wiki/Scheduling_(computing)#First_come,_first_served

Contributed By:- [Ashwani Rathee](https://github.com/ashwani-rathee)
"""
function fcfs(n::Integer, process_id, burst_time)
    if n < 0
        throw(ArgumentError("number of processes must be non-negative"))
    end
    if n > length(burst_time) || n > length(process_id)
        throw(BoundsError(burst_time, 1:n))
    end
    if n == 0
        T = isconcretetype(eltype(burst_time)) ? eltype(burst_time) : Float64
        return process_id, burst_time, T[], T[], 0.0, 0.0
    end

    T = if isconcretetype(eltype(burst_time))
        eltype(burst_time)
    else
        acc_t = typeof(burst_time[1])
        for i in 2:n
            acc_t = promote_type(acc_t, typeof(burst_time[i]))
        end
        acc_t
    end

    waiting_time = Vector{T}(undef, n)
    turnaround_time = Vector{T}(undef, n)
    @inbounds begin
        w = zero(T)
        waiting_time[1] = w
        b = burst_time[1]
        turnaround_time[1] = b
        total_wait = w
        total_turn = b
        for i in 2:n
            w += b
            b = burst_time[i]
            t = w + b
            waiting_time[i] = w
            turnaround_time[i] = t
            total_wait += w
            total_turn += t
        end
    end

    avg_waiting_time = total_wait / n
    avg_turnaround_time = total_turn / n

    return process_id,
    burst_time,
    waiting_time,
    turnaround_time,
    avg_waiting_time,
    avg_turnaround_time
end
