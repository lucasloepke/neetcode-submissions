class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var snums = nums.enumerated().sorted {$0.element < $1.element}
        var p1 = 0, p2 = nums.count - 1

        while p1 != p2 {
            var guess = snums[p1].element + snums[p2].element
            if guess > target {p2 -= 1}
            else if guess < target {p1 += 1}
            else {return [snums[p1].offset, snums[p2].offset].sorted()}
        }
        return [0, 0]
    }
}