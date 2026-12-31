"""
    euler_method(f, x0, span, h=1.0e-2)

Calculate the solution to a differential equation using forward euler method.
"""
function euler_method(f, x0, span, h = 1.0e-2)
    s, e = span
    h > 0 || throw(DomainError(h, "step size h must be positive"))
    e >= s || throw(DomainError(span, "span end must be >= span start"))
    steps = Int(floor((e - s) / h))
    steps < 1 && throw(ArgumentError("step size h produces fewer than 1 step"))
    x = Vector{Float64}(undef, steps)
    t = Vector{Float64}(undef, steps)
    @inbounds begin
        x[1] = x0
        t[1] = s
        for i in 1:(steps-1)
            x[i+1] = x[i] + h * f(x[i], t[i])
            t[i+1] = s + i * h
        end
    end
    return x, t
end
