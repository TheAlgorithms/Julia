const KILOGRAM_CHART = Dict{String,Float64}(
    "kilogram" => 1.0,
    "gram" => 1e3,
    "milligram" => 1e6,
    "metric-ton" => 1e-3,
    "long-ton" => 0.0009842073,
    "short-ton" => 0.0011023122,
    "pound" => 2.2046244202,
    "ounce" => 35.273990723,
    "carrat" => 5000.0,
    "carat" => 5000.0,
    "atomic-mass-unit" => 6.022136652e26,
)

const WEIGHT_TYPE_CHART = Dict{String,Float64}(
    "kilogram" => 1.0,
    "gram" => 1e-3,
    "milligram" => 1e-6,
    "metric-ton" => 1e3,
    "long-ton" => 1016.04608,
    "short-ton" => 907.184,
    "pound" => 0.453592,
    "ounce" => 0.0283495,
    "carrat" => 0.0002,
    "carat" => 0.0002,
    "atomic-mass-unit" => 1.660540199e-27,
)

function weight_conversion(
    value::Real,
    from_type::AbstractString,
    to_type::AbstractString,
)
    to_factor = get(KILOGRAM_CHART, to_type, nothing)
    from_factor = get(WEIGHT_TYPE_CHART, from_type, nothing)
    if isnothing(to_factor) || isnothing(from_factor)
        error(
            "Invalid 'from_type' or 'to_type' value: $(from_type), $(to_type)\n",
            "Supported values are: $(keys(WEIGHT_TYPE_CHART))",
        )
    end
    from_type == to_type && return float(value)
    return value * to_factor * from_factor
end
