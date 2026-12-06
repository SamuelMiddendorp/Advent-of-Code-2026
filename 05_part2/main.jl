function main()
    println("Hello day 5")
    commands = split(read(open("in.txt"), String), " ")
    commands = map(x -> filter(x -> x != '[', filter(x -> x != ']', x)), commands)
    results = evaluate(commands)
    results = map(x -> parse(Int64, x), results)
    result = sum(unique(results))
    println(result)
end
function evaluate(commands)
    queue = ["0"]
    results = []
    while !isempty(queue)
        val = popfirst!(queue)
        push!(results, val)
        for command in commands
            action = route(command)
            newVal = action(val)
            if length(newVal) > 4 || length(findall(==(newVal), results)) > 0
                continue
            end
            push!(queue, newVal)
        end
    end
    return results
end
function append(addition, value)
    if value == "0"
        return addition
    else
        return value * addition
    end
end
function mul(factor, value)
    return string(parse(Int64, value) * factor)
end
function div(factor, value)
    return string(parse(Int64, value) ÷ factor)
end
function findReplace(find, replacer, value)
    return replace(value, find => replacer)
end
function oct(value)
    res = ""
    while value != 0
        value, rem= divrem(value, 8)
        res = string(rem) * res
    end
    return res == "" ? "0" : res
end

function bksp(value)
    if length(value) == 1
        return "0"
    else
        return value[1:end - 1]
    end
end

function route(command)
    # Route and set correct data type for consuming functions
    if length(split(command, '*')) > 1
        factor = parse(Int64, split(command, '*')[2])
        return x -> mul(factor, x)
    end
    if length(split(command, '/')) > 1
        factor = parse(Int64, split(command, '/')[2])
        return x -> div(factor, x)
    end
    if length(split(command, "->")) > 1
        operands = split(command, "->") 
        find = operands[1]
        replace = operands[2]
        return x -> findReplace(find, replace, string(x))
    end
    if command == "oct"
        return x -> oct(parse(Int64, x))
    end
    if command == "bksp"
        return x -> bksp(string(x))
    end
    # Append command is left
    return x -> append(command, string(x))
end
main()