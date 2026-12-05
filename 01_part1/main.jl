println("Hello day 1")
# Make top occurances variable
top = 3

# Input handling
ids = map(x -> parse(Int64,x), split(read(open("in.txt"), String)))

# Build occurances dict
occurances = Dict()
for id in ids
    global occurances
    if haskey(occurances, id)
        occurances[id] += 1
    else
        occurances[id] = 1
    end
end

# Sort dictionary by ocurrance count
gizmos_contraptions_apparatuses = sort(collect(occurances), by = tuple -> last(tuple), rev = true)[1:top]

# Calculate result
result = prod(map(x -> first(x), gizmos_contraptions_apparatuses))

# Print result
println(result)