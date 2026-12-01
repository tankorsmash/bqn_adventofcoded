part2 = 0
from icecream import ic
from functools import lru_cache

@lru_cache(maxsize=10_000)
def single_blink(stone):
    s = str(stone)
    if stone == 0:
        return [0]

    elif len(s) % 2 == 0:
        return [int(s[:len(s)//2]), int(s[len(s)//2:])]

    else:
        return [stone*2024]

def blink(nums):
    return [single_blink(ic(n)) for n in nums]
# with open("./inputs/2024/day11.txt") as f:
with open("./samples/2024/day11.txt") as f:
    for line in f.readlines():
        line = line.strip()

        nums = [int(x) for x in line.split()]
    for n in [*blink(nums)]:
        blink([n])
