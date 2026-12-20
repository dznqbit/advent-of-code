-- http://adventofcode.com/2026/day/2
local input = io.read("*all")

local ptn = "roygbv"
local ptnc = string.len(ptn) -- pattern length
local ptna = {}              -- array of colors
local ptni = {}              -- assoc array of indices

for c in ptn:gmatch(".") do
  table.insert(ptna, c)
end

for i, v in ipairs(ptna) do
  ptni[v] = i
end

-- p pattern _array_ eg ["r", "o", "y", "g", "b", "v"]
-- cv current value eg "o"
-- nv next value eg "v"
-- returns looping distance from cv to nv.
--   eg distance("roygbv", "o", "v") would return 4
--   eg distance("roygbv", "b", "o") would return 3
local function distance(cv, nv)
  local icv = ptni[cv]
  local inv = ptni[nv]

  if icv < inv then return inv - icv end
  if icv > inv then return ptnc - (icv - inv) end
  return ptnc
end

local pt1 = 0;     -- local distance
local pt1cc = "r"; -- current color
for nc in input:gmatch("%a") do
  pt1 = pt1 + distance(pt1cc, nc)
  pt1cc = nc
end

print(string.format("Pt 1: %s", pt1))

-- Part2
-- Now we want to find the optimal program for distance given our initial program
local rc = {} -- Remaining # of colors
for c in input:gmatch("%a") do
  rc[c] = (rc[c] or 0) + 1
end

local function crc()
  local sum = 0
  for v in pairs(rc) do
    sum = sum + rc[v]
  end
  return sum
end

local oprg = {}
local occ = "r"

while (crc() > 0) do
  -- Find longest step color, apply it to program
  local lsc;

  for c, cc in pairs(rc) do
    if cc > 0 then
      if lsc == nil then
        lsc = c
      else
        if distance(occ, lsc) < distance(occ, c) then
          lsc = c
        end
      end
    end
  end

  -- print("OK next best step is", lsc, " with d ", distance(occ, lsc))
  if lsc then
    occ = lsc
    table.insert(oprg, occ)
    rc[occ] = rc[occ] - 1
  else
    break
  end
end

local pt2 = 0
local pt2cc = "r"
for i, nc in pairs(oprg) do
  pt2 = pt2 + distance(pt2cc, nc)
  pt2cc = nc
end

print(string.format("Pt 2: %s", pt2))
