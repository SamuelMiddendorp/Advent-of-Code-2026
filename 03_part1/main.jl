println("Hello day 3")
println("This one is going to be rough")

# Init trees as a 2 dimensional array
trees = split(read(open("in.txt"), String), "\r\n")
# strides needed for calculations and iterations
width = length(trees[1])
height = length(trees)
println("width: " * string(width) * " x height: " * string(height))

count = 0
for y in 1:height
    global count
    for x in 1:width
        tree = trees[y][x]
        if tree != '#'
            continue
        end
        for otherMatch in x+1:width
            if trees[y][otherMatch] != '#'
                continue
            end
            offset = otherMatch - x
            if y + offset > height
                continue
            end
            if trees[y + offset][x] == '#' && trees[y + offset][otherMatch] == '#'
                println("found at x:" * string(x) * " and y: " * string(y) * " with size: " * string(offset))
                count += 1
            end
        end
    end
end

println(count)




