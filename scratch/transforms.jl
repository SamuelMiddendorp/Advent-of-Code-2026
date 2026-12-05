letters = [1,2,3,4,10,22]
foo = Dict([("A", 1), ("B", 8)])

values = map(x -> last(x), collect(foo))
product = prod(values)

println(product)

