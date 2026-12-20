-- http://adventofcode.com/2026/day/1

local ikc = {}

for l in io.stdin:lines() do
  ikc[l] = (ikc[l] or 0) + 1
end

local pt1k = {}
for k, _ in pairs(ikc) do
  table.insert(pt1k, k) 
end

table.sort(pt1k, function(k1, k2) return ikc[k1] > ikc[k2] end)
local pt1 = pt1k[1] * pt1k[2] * pt1k[3]
print(string.format("Pt 1: %d", pt1))

local pt2k = {}
for k, _ in pairs(ikc) do
  table.insert(pt2k, k) 
end
table.sort(pt1k, function(k1, k2) return ikc[k1] < ikc[k2] end)
local pt2 = pt1k[1] * pt1k[2] * pt1k[3]


print(string.format("Pt 2: %s", pt2))
