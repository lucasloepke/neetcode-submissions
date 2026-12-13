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
    func isSameTree(_ p: TreeNode?, _ q: TreeNode?) -> Bool {
        // base, if both empty, true, else false
        guard let p, let q else {
            return p == nil && q == nil
        }

        // recurse
        return p.val == q.val && isSameTree(p.left, q.left) && isSameTree(p.right,q.right)
    }
}
