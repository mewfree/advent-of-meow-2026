using StatsBase

input = [parse(Int, line) for line in eachline("example.txt")]
counts = countmap(input)
top3 = first.(sort(collect(counts), by = last, rev = true)[1:min(3, length(counts))])
result = prod(top3)
println("Part 1: $result")

bottom3 = first.(sort(collect(counts), by = last)[1:min(3, length(counts))])
result2 = prod(bottom3)
println("Part 2: $result2")
