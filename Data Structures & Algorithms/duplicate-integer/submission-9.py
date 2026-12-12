class Solution:
    def hasDuplicate(self, nums: List[int]) -> bool:
        nums.sort()
        if len(nums) > 1:
            prev = nums[0]
            for i in nums[1::]:
                if i == prev:
                    return True
                else:
                    prev = i
            return False
        else:
            return False
        