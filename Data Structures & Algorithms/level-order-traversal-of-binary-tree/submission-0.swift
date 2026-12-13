/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        // bfs with labeling
        var list: [[Int]] = []
        guard let root else { return list }
        var queue: [TreeNode] = [root]

        // iterative. for each level, add node vals to list
        while !queue.isEmpty {
            var temp: [Int] = []
            var nextq: [TreeNode] = []
            // build this levels values
            for i in queue { 
                temp.append(i.val)
                // build next levels nodes
                if let left = i.left { nextq.append(left) }
                if let right = i.right { nextq.append(right) }
            }
            list.append(temp)
            // refill queue
            queue = nextq
        }
        return list
    }
}
