//
//  TaskList.swift
//  ListView
//
//  Created by 丹内智弥 on 2025/11/02.
//

import Foundation
import Foundation

struct ExampleTask {
    let taskList = [
        "掃除",
        "洗濯",
        "料理",
        "買い物",
        "読書",
        "運動"
    ]
}
 //エンコード/デコードが可能なようにcodableに準拠
struct Task: Codable, Identifiable{
    var id = UUID()//ユニーク(一意）なIDを自動で生成
    var taskItem: String
}
