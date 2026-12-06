function main()
    println("Hello day 4")
    # Init trees as a 2 dimensional array
    codes = split(read(open("in.txt"), String), "\r\n")
    codes = [join(codes, "")]
    count = 0
    for code in codes
        count += crack(code)
    end
    println(count)
end
function crack(code)
    # Edge cases
    codeLength = length(code)
    questionMarkAmount = length(findall(==('?'), code))
    if (codeLength - 1) <= questionMarkAmount
        return 1
    end
    filterCode = filter(!=('?'), code)
    singleGlyp = first(filterCode)
    if length(findall(==(singleGlyp), filterCode)) == length(filterCode)
        return 1
    end
    # Meat and potat
    for i in 1:codeLength
        if check(code, i)
            return i
        end
    end
end
function check(code, solutionLength)
    codeLength = length(code)
    # Padd code with ? for simplyfing segmentation
    segmentCount = codeLength ÷ solutionLength
    if codeLength % solutionLength!= 0
        segmentCount += 1
        dif = solutionLength * segmentCount - codeLength
        for i in 1:dif
            code = code * "?"
        end
    end
    # Build and assert segments
    segments = []
    for i in 1:segmentCount
        currentIndex = (i - 1) * solutionLength + 1
        nextIndex = i  * solutionLength
        newSegment = code[currentIndex:nextIndex]
        for segment in segments
            if hasConflict(segment, newSegment)
                return false
            end
        end
        push!(segments, newSegment)
    end
    return true
end

function hasConflict(segment, segmentToCheck)
    # Params should be same length
    for i in 1:length(segment)
        if segmentToCheck[i] != '?' && segment[i] != '?' && segment[i] != segmentToCheck[i]
            return true
        end
    end
    return false
end
main()