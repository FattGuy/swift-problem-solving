//
//  Necklace.swift
//  swift-problem-solving
//
//  Created by Feng Chang on 5/17/26.
//

struct Necklace {
    func solve(_ s: String) {
        let chars = Array(s)
        let n = chars.count
        
        // 边界条件
        let totalA = chars.filter { $0 == "A" }.count
        let totalB = n - totalA
        
        guard totalA % 2 == 0 && totalB % 2 == 0 else {
            print("NO")
            return
        }
        
        // 特殊情况：全是同一种字符
        // 比如 BB，任意切都满足
        if totalA == 0 || totalB == 0 {
            print("YES")
            print("1 \(n / 2 + 1)")
            return
        }
        
        let targetA = totalA / 2
        let half = n / 2
        let doubled = chars + chars  // s + s 展开环形
        
        // 定长滑动窗口，窗口大小 n/2
        var countA = 0
        
        // 初始化第一个窗口
        for i in 0..<half {
            if doubled[i] == "A" { countA += 1 }
        }
        
        // 检查第一个窗口
        if countA == targetA {
            print("YES")
            print("1 \(half + 1)")
            return
        }
        
        // 滑动窗口
        for i in 1..<n {
            // 右端进入
            if doubled[i + half - 1] == "A" { countA += 1 }
            // 左端滑出
            if doubled[i - 1] == "A" { countA -= 1 }
            
            if countA == targetA {
                let cut1 = i + 1          // 窗口起点对应的切口
                let cut2 = i + half + 1   // 窗口终点后一位对应的切口
                // 转换回原字符串的切口（对 n 取模，切口范围 1...n）
                let c1 = ((cut1 - 1) % n) + 1
                let c2 = ((cut2 - 1) % n) + 1
                print("YES")
                print("\(c1) \(c2)")
                return
            }
        }
        
        print("NO")
    }
}
