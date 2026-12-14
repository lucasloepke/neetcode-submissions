class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        let ints = intervals.sorted { $0[0] < $1[0] }
        var list: [[Int]] = [ints[0]]
        for i in ints.dropFirst() {
            if i[0] <= list[list.count-1][1] {
                let cur = list[list.count-1][1]
                list[list.count-1][1] = max(i[1], cur)
            } else {
                list.append(i)
            }
        }
        return list
    }
}
