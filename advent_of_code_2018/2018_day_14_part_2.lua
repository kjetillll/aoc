local input = 607331
local recipes, elf1, elf2 = {3, 7}, 1, 2
local v = 0
for i = 1, math.huge do
    local s = recipes[elf1]
            + recipes[elf2]
    if s >= 10 then
	recipes[ #recipes + 1 ] = 1
	v = (v * 10 + 1) % 1e6
	if v == input then print("Answer: ", #recipes-6) break end
    end
    recipes[ #recipes + 1 ] = s % 10
    v = (v * 10 + s % 10) % 1e6
    if v == input then print("Answer: ", #recipes-6) break end
    elf1 = (elf1 + recipes[elf1]) % #recipes + 1
    elf2 = (elf2 + recipes[elf2]) % #recipes + 1
end

-- time lua 2018_day_14_part_2.lua   # 2.62 seconds
-- Answer:         20258123
--
-- https://www.reddit.com/r/adventofcode/comments/a61ojp/2018_day_14_solutions/
