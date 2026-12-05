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
        # loop for axis aligned squares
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
        # loop for non axis aligned, granted axis aligned have already been found
        for otherMatchX in x+1:width
            for otherMatchY in y+1:height
            Xoffset = otherMatchX - x
            Yoffset = otherMatchY - y
                if trees[otherMatchY][otherMatchX] != '#'
                    continue
                end
                if otherMatchY + Xoffset > height
                    continue
                end
                if otherMatchX - Yoffset < 1
                    continue
                end
                if trees[otherMatchY + Xoffset][otherMatchX - Yoffset] != '#'
                    continue
                end
                if y + Xoffset > height
                    continue
                end
                if x - Yoffset < 1
                    continue
                end
                if trees[y + Xoffset][x - Yoffset] != '#'
                    continue
                end
                count += 1
            end
        end
    end
end

println(count)




