//
//  File.swift
//  swift-problem-solving
//
//  Created by Feng Chang on 5/18/26.
//

import Foundation

struct GameOfLife {
    func gameOfLife(_ board: inout [[Int]]) {
        let m = board.count
        let n = board[0].count
        let dirs = [(-1,-1),(-1,0),(-1,1),(0,-1),(0,1),(1,-1),(1,0),(1,1)]
        
        // 第一遍：标记中间状态
        for i in 0..<m {
            for j in 0..<n {
                var liveNeighbors = 0
                for (di, dj) in dirs {
                    let ni = i + di
                    let nj = j + dj
                    guard ni >= 0 && ni < m && nj >= 0 && nj < n else { continue }
                    // 原来是 1 或 2（2表示原来是1现在要变0）
                    if abs(board[ni][nj]) == 1 || board[ni][nj] == 2 {
                        liveNeighbors += 1
                    }
                }
                
                if board[i][j] == 1 {
                    if liveNeighbors < 2 || liveNeighbors > 3 {
                        board[i][j] = 2   // 1 → 0
                    }
                } else {
                    if liveNeighbors == 3 {
                        board[i][j] = -1  // 0 → 1
                    }
                }
            }
        }
        
        // 第二遍：还原最终状态
        for i in 0..<m {
            for j in 0..<n {
                if board[i][j] == 2 { board[i][j] = 0 }
                if board[i][j] == -1 { board[i][j] = 1 }
            }
        }
    }
}
