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
    func invertTree(_ root: TreeNode?) -> TreeNode? {
        // base
        guard let root else {
            return nil
        }

        // recursive
        let temp = root.left
        root.left = invertTree(root.right)
        root.right = invertTree(temp)
        return root
    }
}
