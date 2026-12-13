class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var output: [[String]] = []
        var dict: [String:[String]] = [:]
        for i in strs {
            var temp = String(i.sorted())
            dict[temp, default: []].append(i)
        }
        return Array(dict.values)
    }
}
