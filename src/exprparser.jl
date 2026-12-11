export parseexpr

#=
for (TL, TR, OP) in [
    (Integer, Integer, ://),
    (Integer, Rational, ://),
    (Rational, Integer, ://),
    (Rational, Rational, ://),
    (Real, Real, :/)
]
    @eval begin
        divide(lhs::$TL, rhs::$TR) = ($OP)(lhs, rhs)
        divide(lhs::Complex{<:$TL}, rhs::$TR) = ($OP)(lhs, rhs)
        divide(lhs::$TL, rhs::Complex{<:$TR}) = ($OP)(lhs, rhs)
        divide(lhs::Complex{<:$TL}, rhs::Complex{<:$TR}) = ($OP)(lhs, rhs)
    end
end
rdivide(lhs::Number, rhs::Number) = divide(rhs, lhs)
=#

cospi_sinpi(arg::Number) = cospi(arg) + im*sinpi(arg)

const SYMBOL_DATABASE = Dict(
    :i => im,  :im => im,
    :pi => pi,  :π => π,
    :+ => (+),  :- => (-),  :* => (*),  :^ => (^),
    #:/ => (divide),  :\ => (rdivide), :// => (divide),
    :/ => (/), :\ => (\), :// => (//),
    :cos => cos,  :sin => sin,  :tan => tan,
    :cosh => cosh,  :sinh => sinh,  :tanh => tanh,
    :exp => exp,
    :cospi => cospi,  :sinpi => sinpi,
    :cis => cis,  :cispi => cospi_sinpi,
    :sqrt => sqrt,
    :log => log,
    :abs => abs,  :abs2 => abs2,  :sign => sign,
    :conj => conj,  :real => real,  :imag => imag,
    :angle => angle,
)

evalexpr(expr::Number) = expr
function evalexpr(expr::Symbol)
    if haskey(SYMBOL_DATABASE, expr)
        return SYMBOL_DATABASE[expr]
    else
        throw(ArgumentError("unsupported symbol $expr"))
    end
end

function evalexpr(expr::Expr)
    if expr.head == :call
        ftn, args = Iterators.peel(evalexpr.(expr.args))
        return ftn(args...)
    elseif expr.head == :vect
        return [(evalexpr.(expr.args))...]
    elseif expr.head == :tuple
        return tuple((evalexpr.(expr.args))...)
    elseif expr.head == :hcat
        return hcat((evalexpr.(expr.args))...)
    elseif expr.head == :row
        return hcat((evalexpr.(expr.args))...)
    elseif expr.head == :vcat
        return vcat((evalexpr.(expr.args))...)
    else
        throw(ArgumentError("unsupported expression $expr"))
    end
end

"""
    parseexpr(expr)

Parse and evaluate the mathematical expression `expr`.

A `Number` is returned as is. An `AbstractString` is parsed with Julia's parser and
evaluated using a fixed table of constants (`i`, `im`, `pi`, `π`), arithmetic operators
(`+`, `-`, `*`, `/`, `//`, `\\`, `^`), and elementary functions
(`cos`, `sin`, `tan`, `cosh`, `sinh`, `tanh`, `exp`, `cospi`, `sinpi`, `cis`, `cispi`,
`sqrt`, `log`, `abs`, `abs2`, `sign`, `conj`, `real`, `imag`, `angle`).
Vector, matrix, and tuple literals are supported.
An `AbstractArray` is parsed elementwise.

Throws `ArgumentError` for symbols and expressions that are not supported.

# Examples
```jldoctest
julia> using MathExpr

julia> parseexpr("2//3 + 1")
5//3

julia> parseexpr("[1, 2, 3i]")
3-element Vector{Complex{Int64}}:
 1 + 0im
 2 + 0im
 0 + 3im
```
"""
parseexpr(expr::Number) = expr
parseexpr(expr::AbstractString) = evalexpr(Meta.parse(expr))
parseexpr(expr::AbstractArray) = [parseexpr(elem) for elem in expr]

@deprecate parse_expr(x) parseexpr(x)

"""
    parse_expr(expr)

Deprecated. Use [`parseexpr`](@ref) instead.
"""
parse_expr

#= # commented for now
function parsetable(s::AbstractString)
    s = strip(s)
    rows = Vector{Int}[]
    for line in split(s, "\n")
        line = strip(line)
        row = [parse(Int, x) for x in split(line)]
        !isempty(row) && push!(rows, row)
    end
    return transpose(hcat(rows...))
end
=#
