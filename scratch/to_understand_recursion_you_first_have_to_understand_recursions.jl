function main()
    # We want to try every possible code 
    options = ["a", "b", "c", "d", "e"]

    # our pin is 3 long

    # How to define all the combinations for a length of 3
    #codes = makeCodes([], pinLength, options, [])
    results = evaluate(options)

    #println(codes)
end

function evaluate(commands)
    queue = ["0"]
end
function run(program)
    if length(program) > 4
        return ("20", true)
    end
    return ("20", false)
end
function makeCodes(code, depth, options, codes)
    if length(code) == depth
        push!(codes, code)
        return codes
    else
        for option in options
            codes = makeCodes(vcat(code, option), depth, options, codes)
        end
        return codes
    end
end
main()