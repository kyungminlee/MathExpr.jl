export extendedgcd
export tuplelength
export tupleadd
export tuplesubtract
export tuplezero
export tupleone
export choptol!


"""
    extendedgcd(a::Integer, b::Integer)

Return `(r, [x, y])`, where `r` is the non-negative greatest common divisor of `a` and `b`,
and `x` and `y` are Bézout coefficients satisfying `x*a + y*b == r`.

# Examples
```jldoctest
julia> using MathExpr

julia> extendedgcd(6, 9)
(3, [-1, 1])
```
"""
function extendedgcd(a::Integer, b::Integer)
    sign_a, sign_b = sign(a), sign(b)
    s, old_s = 0, 1
    r, old_r = abs(b), abs(a)
    while r != 0
        quotient = old_r ÷ r
        (old_r, r) = (r, old_r - quotient * r)
        (old_s, s) = (s, old_s - quotient * s)
    end
    if b != 0
        bezout_t = (old_r - old_s * abs(a)) ÷ abs(b)
    else
        bezout_t = 0
    end
    return (old_r, [sign_a * old_s, sign_b * bezout_t])
end


"""
    tuplelength(t::Tuple)
    tuplelength(::Type{<:Tuple})

Return the number of elements of a tuple or of a tuple type.
"""
tuplelength(::Type{<:NTuple{N, Any}}) where N = N
tuplelength(::NTuple{N, Any}) where N = N

"""
    tupleadd(l::T, r::T) where {T<:Tuple}

Return the elementwise sum of two tuples of the same type.
"""
tupleadd(l::T, r::T) where {T<:Tuple} = l .+ r

"""
    tuplesubtract(l::T, r::T) where {T<:Tuple}

Return the elementwise difference of two tuples of the same type.
"""
tuplesubtract(l::T, r::T) where {T<:Tuple} = l .- r

"""
    tuplezero(t::Tuple)
    tuplezero(::Type{<:Tuple})

Return a tuple whose elements are the `zero` of each element type of the tuple (type).
"""
tuplezero(::Type{T}) where {T<:Tuple} = ((zero(S) for S in T.parameters)...,)

"""
    tupleone(t::Tuple)
    tupleone(::Type{<:Tuple})

Return a tuple whose elements are the `one` of each element type of the tuple (type).
"""
tupleone(::Type{T}) where {T<:Tuple} = ((one(S) for S in T.parameters)...,)

tuplezero(::T) where {T<:Tuple} = ((zero(S) for S in T.parameters)...,)
tupleone(::T) where {T<:Tuple} = ((one(S) for S in T.parameters)...,)


"""
    choptol!(d::Dict, tol::Real)

Delete from `d` every entry whose value `v` satisfies `abs(v) < tol`, and return `d`.
"""
function choptol!(d::Dict{K, V}, tol::Real) where {K, V<:Number}
    to_delete = K[k for (k, v) in d if abs(v) < tol]
    for k in to_delete
        delete!(d, k)
    end
    return d
end
