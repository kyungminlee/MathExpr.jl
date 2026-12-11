using Documenter, MathExpr

makedocs(;
    modules=[MathExpr],
    doctest=true,
    checkdocs=:all,
    format=Documenter.HTML(prettyurls=!("local" in ARGS)),
    pages=[
        "Home" => "index.md",
    ],
    sitename="MathExpr.jl",
    authors="Kyungmin Lee",
)

if !("local" in ARGS)
    deploydocs(;
        repo="github.com/kyungminlee/MathExpr.jl.git",
        devbranch="main",
    )
end
