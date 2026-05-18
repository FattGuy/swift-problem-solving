//
//  File.swift
//  swift-problem-solving
//
//  Created by Feng Chang on 5/17/26.
//

import Foundation

struct Goldchain {
    func canSplit(_ nums: [Int]) -> Bool {
        let n = nums.count
        let total = nums.reduce(0, +)
        
        // 构建前缀和
        var prefix = [Int](repeating: 0, count: n + 1)
        for i in 0..<n {
            prefix[i + 1] = prefix[i] + nums[i]
        }
        
        // 外层：枚举取掉哪个节点
        for i in 0..<n {
            let remaining = total - nums[i]
            
            // 取掉后总重是奇数，不可能平分
            if remaining % 2 != 0 { continue }
            let target = remaining / 2
            
            // 内层：枚举截断点 j（截断点是 j 和 j+1 之间）
            for j in 0..<n - 1 {
                if j == i { continue }  // 截断点不能在取掉的节点上
                
                // 左段 sum，需要跳过取掉的节点 i
                let leftSum: Int
                if j < i {
                    // 截断点在 i 左边，左段不含 i
                    leftSum = prefix[j + 1]
                } else {
                    // 截断点在 i 右边，左段含 i，要减掉
                    leftSum = prefix[j + 1] - nums[i]
                }
                
                if leftSum == target { return true }
            }
        }
        
        return false
    }
    
    //follow up
    func allSplits(_ nums: [Int]) -> [(removed: Int, leftSum: Int)] {
        let n = nums.count
        let total = nums.reduce(0, +)
        
        var prefix = [Int](repeating: 0, count: n + 1)
        for i in 0..<n {
            prefix[i + 1] = prefix[i] + nums[i]
        }
        
        var results = [(removed: Int, leftSum: Int)]()
        
        for i in 0..<n {
            let remaining = total - nums[i]
            if remaining % 2 != 0 { continue }
            let target = remaining / 2
            
            for j in 0..<n - 1 {
                if j == i { continue }
                
                let leftSum: Int
                if j < i {
                    leftSum = prefix[j + 1]
                } else {
                    leftSum = prefix[j + 1] - nums[i]
                }
                
                if leftSum == target {
                    results.append((removed: i, leftSum: target))
                }
            }
        }
        
        return results
    }
}
