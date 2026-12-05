println("Hello day 2")

function transform(instructions)
    new = []
    newOrder = [[startingChar];reverse(order[2:end])]
    for waypoint in newOrder 
        count = length(findall(==(waypoint), instructions))
        for i in 1:count
            push!(new, waypoint)
        end
    end
    return new
end
# Order of waypoints
order = split("roygbv", "")
orderLength = length(order)
startingChar = "r"

instructions = split(read(open("in.txt"), String), "")
instructions = transform(instructions)
println("Changed instructions to: " * (join(instructions, "")))

count = 0
prev = startingChar
for instruction in instructions
    println("Traveling to: " * instruction)
    global count
    global prev 
    global orderLength 
    prevIndex = findfirst(==(prev), order)
    currentIndex = findfirst(==(instruction), order)
    println("Indexes: " * string(prevIndex) * " and " * string(currentIndex))
    travel = 0
    if prevIndex == currentIndex
        travel = orderLength 
    elseif prevIndex < currentIndex
        travel = (currentIndex - prevIndex)
    elseif prevIndex > currentIndex
        travel = (orderLength - prevIndex + currentIndex)
    end
    println("Traveling " * string(travel))
    count += travel
    prev = instruction
end

println(count)

