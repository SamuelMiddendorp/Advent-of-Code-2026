function main()
    println("Hello day 6")

    instructions = split(read(open("in.txt"), String))
    connection = Dict()
    for instruction in instructions
        subject, rest = split(instruction, "-")
        neighbours = split(rest, ",")
        if haskey(connection, subject)
            connection[subject] = vcat(connection[subject], neighbours)
        else
            connection[subject] = neighbours
        end
        for neighbour in neighbours
            if haskey(connection, neighbour)
                connection[neighbour] = vcat(connection[neighbour], [subject])
            else
                connection[neighbour] = [subject]
            end
        end
    end
    corners = filter(pair -> length(last(pair)) < 3, connection)
    for node in keys(connection)
        results = []
        for corner in keys(corners)
            push!(results, shortest(connection, node, corner))
        end
        println("Distance to corners " * join(results, "-") * " from node" * node)
        if results == [40,40,40,40]
            println("Found node!")
            break;
        end

    end
end

function shortest(graph, start, goal)
    seen = [start]
    toVisit = [(start, 0)]
    while !isempty(toVisit)
        current, dist = popfirst!(toVisit)
        for neighbour in graph[current]
            if neighbour in seen
                continue
            end
            if neighbour == goal
                return dist + 1
            end
            push!(seen, neighbour)
            push!(toVisit, (neighbour, dist + 1))
        end
    end
    return 0
end
main()