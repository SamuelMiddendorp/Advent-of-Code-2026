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
    target = "2026"
    corners = filter(pair -> length(last(pair)) < 3, connection)
    results = []
    for (node, (x,y)) in [("1", (47,30)), ("2", (29,59)), ("3", (56,35))]
        res = shortest(connection, node, target)
        println("Distance to id 2026: " * string(res) * " from node " * node)
        push!(results, unique(circleBres(x,y,res)))
    end
    one,two,three = results
    all = union(one, two, three)

    for x in 1:200
        for y in 1:200
            if (x,y) in all
                print("#")
            else
                print(".")
            end
        end
        print("\n")
    end
end
function drawCircle(xc, yc, x, y)
    res = []
    push!(res, (xc+x, yc+y))
    push!(res, (xc-x, yc+y))
    push!(res, (xc+x, yc-y))
    push!(res, (xc-x, yc-y))
    push!(res, (xc+y, yc+x))
    push!(res, (xc-y, yc+x))
    push!(res, (xc+y, yc-x))
    push!(res, (xc-y, yc-x))
    return res
end

function circleBres(xc, yc, r)
    res = []
    x = 0
    y = r
    d = 3 - 2 * r
    res = vcat(res, drawCircle(xc, yc, x, y))
    while y >= x
        if d > 0
            y-=1 
            d = d + 4 * (x - y) + 10;
        else
            d = d + 4 * x + 6;
        end
        x+=1
        res = vcat(res, drawCircle(xc, yc, x, y))
    end
    return res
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