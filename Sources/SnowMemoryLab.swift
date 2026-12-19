
import Foundation

public struct MemorySearchResult: Identifiable {
    public let id: Int
    public let offset: String
    public let value: Int
}

public final class CoinMemoryLab {

    public private(set) var coins: Int = 100

    private var simulatedMemory: [Int: Int] = [
        0x1000: 100,
        0x1004: 25,
        0x1008: 500,
        0x100C: 100,
        0x1010: 8,
        0x1014: 250
    ]

    private var candidates: [Int] = []

    public init() {}

    // 增加金币
    public func earn(_ amount: Int) {
        guard amount > 0 else { return }
        coins += amount
        simulatedMemory[0x1000] = coins
    }

    // 消耗金币
    public func spend(_ amount: Int) -> Bool {
        guard amount > 0, coins >= amount else {
            return false
        }

        coins -= amount
        simulatedMemory[0x1000] = coins
        return true
    }

    // 第一次搜索指定数值
    public func search(value: Int) -> [MemorySearchResult] {
        candidates = simulatedMemory.keys.filter {
            simulatedMemory[$0] == value
        }.sorted()

        return results()
    }

    // 再次搜索，缩小候选范围
    public func refineSearch(value: Int) -> [MemorySearchResult] {
        candidates = candidates.filter {
            simulatedMemory[$0] == value
        }

        return results()
    }

    // 修改实验程序中的金币
    public func modifyCoins(to newValue: Int) {
        guard newValue >= 0 else { return }

        coins = newValue
        simulatedMemory[0x1000] = newValue
    }

    // 查看当前金币
    public func currentCoins() -> Int {
        return coins
    }

    // 清空搜索结果
    public func resetSearch() {
        candidates.removeAll()
    }

    private func results() -> [MemorySearchResult] {
        candidates.compactMap { address in
            guard let value = simulatedMemory[address] else {
                return nil
            }

            return MemorySearchResult(
                id: address,
                offset: String(format: "0x%04X", address),
                value: value
            )
        }
    }
}
