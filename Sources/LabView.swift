
import SwiftUI

public struct LabView: View {
    @State private var coins = 100
    @State private var searchValue = "100"
    @State private var modifyValue = "999999"
    @State private var results: [MemorySearchResult] = []
    @State private var logs: [String] = []

    private let lab = CoinMemoryLab()

    public init() {}

    public var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.08, blue: 0.15)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 20) {
                    Image(systemName: "cpu.fill")
                        .font(.system(size: 48))
                        .foregroundColor(.cyan)

                    Text("SNOW MEMORY LAB")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)

                    Text("金币数值实验室")
                        .foregroundColor(.gray)

                    VStack(spacing: 8) {
                        Text("当前实验金币")
                            .foregroundColor(.gray)

                        Text("\(coins)")
                            .font(.system(size: 42, weight: .bold))
                            .foregroundColor(.cyan)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                    Button("增加 100 金币") {
                        lab.earn(100)
                        refresh()
                        log("增加了 100 金币")
                    }
                    .buttonStyle(LabButtonStyle())

                    Button("消耗 25 金币") {
                        if lab.spend(25) {
                            refresh()
                            log("消耗了 25 金币")
                        } else {
                            log("金币不足")
                        }
                    }
                    .buttonStyle(LabButtonStyle())

                    Divider().overlay(Color.gray)

                    Text("数值搜索")
                        .font(.headline)
                        .foregroundColor(.white)

                    TextField("输入要搜索的数值", text: $searchValue)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)

                    Button("搜索数值") {
                        guard let value = Int(searchValue) else {
                            log("搜索数值无效")
                            return
                        }

                        results = lab.search(value: value)
                        log("搜索完成，找到 \(results.count) 个结果")
                    }
                    .buttonStyle(LabButtonStyle())

                    Button("再次搜索") {
                        guard let value = Int(searchValue) else {
                            log("搜索数值无效")
                            return
                        }

                        results = lab.refineSearch(value: value)
                        log("筛选完成，剩余 \(results.count) 个结果")
                    }
                    .buttonStyle(LabButtonStyle())

                    VStack(alignment: .leading, spacing: 10) {
                        Text("搜索结果")
                            .font(.headline)
                            .foregroundColor(.white)

                        if results.isEmpty {
                            Text("暂无结果")
                                .foregroundColor(.gray)
                        }

                        ForEach(results) { item in
                            HStack {
                                Text(item.offset)
                                    .foregroundColor(.cyan)
                                Spacer()
                                Text("\(item.value)")
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }

                    Divider().overlay(Color.gray)

                    Text("修改实验数值")
                        .font(.headline)
                        .foregroundColor(.white)

                    TextField("输入新金币数量", text: $modifyValue)
                        .keyboardType(.numberPad)
                        .textFieldStyle(.roundedBorder)

                    Button("修改实验金币") {
                        guard let value = Int(modifyValue), value >= 0 else {
                            log("请输入有效的非负整数")
                            return
                        }

                        lab.modifyCoins(to: value)
                        refresh()
                        log("实验金币已修改为 \(value)")
                    }
                    .buttonStyle(LabButtonStyle())

                    Button("重置实验") {
                        results = []
                        searchValue = "100"
                        modifyValue = "999999"
                        lab.resetSearch()
                        lab.modifyCoins(to: 100)
                        refresh()
                        log("实验已重置")
                    }
                    .buttonStyle(LabButtonStyle())

                    VStack(alignment: .leading, spacing: 8) {
                        Text("实验日志")
                            .font(.headline)
                            .foregroundColor(.white)

                        ForEach(Array(logs.enumerated()), id: \.offset) { _, item in
                            Text("• \(item)")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Text("说明：本实验只修改本程序创建的模拟数据，不读取其他 App 的内存。")
                        .font(.caption2)
                        .foregroundColor(.orange)
                        .multilineTextAlignment(.center)
                }
                .padding(20)
            }
        }
    }

    private func refresh() {
        coins = lab.currentCoins()
    }

    private func log(_ message: String) {
        logs.insert(message, at: 0)
        if logs.count > 15 {
            logs.removeLast()
        }
    }
}

private struct LabButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.cyan.opacity(configuration.isPressed ? 0.12 : 0.2))
            .foregroundColor(.cyan)
            .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
