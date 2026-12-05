println("Hello day 1")
# Make top occurances variable
top = 3

# Input handling
ids = open("in.txt")
ids = read(ids, String)
ids = split(ids)

# Build occurances dict
occurances = Dict()
for id in ids
    global occurances
    id = parse(Int64, id)
    if haskey(occurances, id)
        occurances[id] += 1
    else
        occurances[id] = 1
    end
end

# Sort dictionary by ocurrance count
gizmos_contraptions_apparatuses = sort(collect(occurances), by = tuple -> last(tuple), rev = true)[1:top]

# Calculate result
result = 1
for id in gizmos_contraptions_apparatuses 
    global result
    result *= first(id)
end

# Print result
println(result)






