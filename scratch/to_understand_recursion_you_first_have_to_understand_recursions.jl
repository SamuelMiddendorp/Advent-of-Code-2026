function main()
    # We want to try every possible code 
    options = ["a", "b", "c", "d", "e", "f"]

    # our pin is 3 long
    pinLength = 3

    # How to define all the combinations for a length of 3
    codes = makeCodes([], pinLength, options, [])

    println(codes)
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