using Documenter, MathExpr

makedocs(;
    modules=[MathExpr],
    format=Documenter.HTML(),
    pages=[
        "Home" => "index.md",
    ],
    sitename="MathExpr.jl",
    authors="Kyungmin Lee",
    warnonly=[:missing_docs],
)

deploydocs(;
    repo="github.com/kyungminlee/MathExpr.jl",
    devbranch="main",
)
