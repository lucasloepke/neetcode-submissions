class Solution {
    func isValid(_ s: String) -> Bool {
        if s.count % 2 != 0 {return false}
        var queue: [Character] = []
        var dict: [Character:Character] = [
            "(":")",
            "{":"}",
            "[":"]" 
        ]
        for i in s {
            if dict.keys.contains(i) {
                queue.append(i)
            } else if let last = queue.last, dict[last] == i {
                queue.removeLast()
            } else {return false}
        }
        return queue.isEmpty
    }
}
