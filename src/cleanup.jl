export cleanupnumber

"""
    cleanupnumber(x, tol)

Round `x` to a nearby "nice" value when it is within `tol` of one.

A floating point number is replaced by the nearest integer multiple of
`1/16`, `√3/16`, or `1/(16√3)` (tried in this order) if, after dividing by that unit,
it is within the absolute tolerance `tol` of an integer; otherwise it is returned unchanged.
Integers and rationals are returned unchanged.
Complex numbers are cleaned up separately in their real and imaginary parts,
and arrays elementwise.

# Arguments
- `x`: a number or an array of numbers
- `tol::Real`: absolute tolerance

# Examples
```jldoctest
julia> using MathExpr

julia> cleanupnumber(0.5000000001, 1E-8)
0.5

julia> cleanupnumber(0.1234567, 1E-8)
0.1234567
```
"""
function cleanupnumber(x::AbstractFloat, tol::Real)
    units = [16, 16/sqrt(3), 16*sqrt(3)]
    for unit in units
        if isapprox(x*unit, round(x*unit); atol=tol)
            return round(x*unit)/unit
        end
    end
    return x
end

cleanupnumber(x::Integer, tol::Real) = x
cleanupnumber(x::Rational{<:Integer}, tol::Real) = x

function cleanupnumber(x::Complex, tol::Real)
    return cleanupnumber(real(x), tol) + im * cleanupnumber(imag(x), tol)
end

cleanupnumber(x::AbstractArray, tol::Real) = [cleanupnumber(y, tol) for y in x]

@deprecate cleanup_number(x, tol) cleanupnumber(x, tol)

"""
    cleanup_number(x, tol)

Deprecated. Use [`cleanupnumber`](@ref) instead.
"""
cleanup_number
