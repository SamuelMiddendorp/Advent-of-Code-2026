function main()
    filledInFunction = supplyLeft()
    result = filledInFunction(5)
    println(result)
end


function supplyLeft()
    return x -> (add(10, x))
end
function add(left, right)
    return left + right
end
main()