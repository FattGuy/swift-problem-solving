//
//  File.swift
//  swift-problem-solving
//
//  Created by Feng Chang on 5/18/26.
//

import Foundation

struct TimeComeAndBack {
    // 输入：每个人对应一个 (timestamp, state)
    // state: true = 进门, false = 出门
    // 输出：每个人对应一个 (timestamp, state)

    func assignTimes(_ events: [(timestamp: Int, isEntering: Bool)]) -> [(timestamp: Int, isEntering: Bool)] {
        let n = events.count
        var result = [(timestamp: Int, isEntering: Bool)](
            repeating: (0, false), count: n
        )
        
        // 按 timestamp 分组，同一时间的人放在一起
        // enterQueue 和 exitQueue 存的是人的索引
        var enterQueue: [Int] = []  // 等待进门的人
        var exitQueue: [Int] = []   // 等待出门的人
        
        // 把所有人按 timestamp 排好，存进两个队列
        // 注意：输入已经有序，索引小的先入队，保证优先级
        for i in 0..<n {
            if events[i].isEntering {
                enterQueue.append(i)
            } else {
                exitQueue.append(i)
            }
        }
        
        var time = 0
        var prevState: Bool? = nil  // nil=没人, true=上一刻进门, false=上一刻出门
        var enterIdx = 0            // enterQueue 的指针
        var exitIdx = 0             // exitQueue 的指针
        var assigned = 0            // 已经结算的人数
        
        // 收集所有不同的 timestamp，跳跃式推进
        var timestamps = Set<Int>()
        for event in events { timestamps.insert(event.timestamp) }
        let sortedTimestamps = timestamps.sorted()
        
        for time in sortedTimestamps {
            // 找出当前 time 有哪些人在等待进门/出门
            var entering: [Int] = []  // 当前时间要进门的人的索引
            var exiting: [Int] = []   // 当前时间要出门的人的索引
            
            while enterIdx < enterQueue.count &&
                  events[enterQueue[enterIdx]].timestamp == time {
                entering.append(enterQueue[enterIdx])
                enterIdx += 1
            }
            while exitIdx < exitQueue.count &&
                  events[exitQueue[exitIdx]].timestamp == time {
                exiting.append(exitQueue[exitIdx])
                exitIdx += 1
            }
            
            // 根据规则决定顺序
            // 规则：上一刻进门 → 进门优先
            //       上一刻出门或nil → 出门优先
            var order: [[Int]]
            if prevState == true {
                order = [entering, exiting]   // 进门优先
            } else {
                order = [exiting, entering]   // 出门优先
            }
            
            // 结算：时间从 time 开始，每人占一秒
            var currentTime = time
            for group in order {
                for personIdx in group {
                    result[personIdx] = (currentTime, events[personIdx].isEntering)
                    // 更新 prevState
                    prevState = events[personIdx].isEntering
                    currentTime += 1
                }
            }
        }
        
        return result
    }
}
