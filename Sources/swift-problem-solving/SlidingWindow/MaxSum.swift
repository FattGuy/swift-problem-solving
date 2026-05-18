//
//  File.swift
//  swift-problem-solving
//
//  Created by Feng Chang on 5/17/26.
//

import Foundation

struct MaxSum {
    func maxSum(_ a: [Int]) -> (i: Int, j: Int) {
        let n = a.count
        
        // 前缀和
        var prefix = [Int](repeating: 0, count: n + 1)
        for k in 0..<n {
            prefix[k + 1] = prefix[k] + a[k]
        }
        
        // 记录每个值第一次和最后一次出现的下标
        var first = [Int: Int]()  // 值 -> 第一次出现的下标
        var last = [Int: Int]()   // 值 -> 最后一次出现的下标
        
        for k in 0..<n {
            if first[a[k]] == nil { first[a[k]] = k }
            last[a[k]] = k
        }
        
        // 枚举每个值，找最大 sum
        var bestSum = Int.min
        var bestI = 0, bestJ = 0
        
        for (val, i) in first {
            let j = last[val]!
            if i == j { continue }  // 只出现一次，跳过
            let sum = prefix[j + 1] - prefix[i]
            if sum > bestSum {
                bestSum = sum
                bestI = i
                bestJ = j
            }
        }
        
        return (bestI, bestJ)
    }
    
    //follow up
    func maxSum(_ a: [Int]) -> (i: Int, j: Int) {
        let n = a.count
        var bestSum = Int.min
        var bestI = 0, bestJ = 0

        for i in 0..<n {
            var sum = a[i]
            var lastJ = i
            var lastSum = a[i]  // 记录最后一次 a[j]==a[i] 时的 sum

            for j in i+1..<n {
                sum += a[j]
                if a[j] == a[i] {
                    lastJ = j
                    lastSum = sum  // 更新到当前位置的 sum
                }
            }

            if lastJ == i { continue }

            if lastSum > bestSum {
                bestSum = lastSum
                bestI = i
                bestJ = lastJ
            }
        }

        return (bestI, bestJ)
    }
}
