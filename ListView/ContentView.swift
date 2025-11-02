//
//  ContentView.swift
//  ListView
//
//  Created by 丹内智弥 on 2025/11/02.
//

import SwiftUI

struct ContentView: View {
    var body: some View{
        FirstView()//FirstViewを表示
        //SecondView()
    }
}

//リストを表示するビュー
struct FirstView: View {
    //"TasksData"というキーでUserDefaltsに保存されたものを監視
    @AppStorage("TasksData") private var tasksData = Data()
    @State var tasksArray: [Task] = [
        
//        Task(taskItem: "洗濯"),
//        Task(taskItem: "ジョギング"),
//        Task(taskItem: "買い物"),
//        Task(taskItem: "掃除"),
    ]
    
    
    // 画面生成時にtasksDataをデコードした値をtasksArrayに入れる
    init(){
        if let decodedTasks = try? JSONDecoder().decode([Task].self, from: tasksData) {
            _tasksArray =  State(initialValue: decodedTasks)
            print(tasksArray)
        }
    }
    var body: some View {
        // タスクを入れておくための配列
        
        NavigationStack{//画面の管理等に使用する
            //"Add New Task"をタップすると
            NavigationLink {
                SecondView(tasksArray: $tasksArray)
                    .navigationTitle(Text("Add Task"))
            } label: {
                Text("Add New Task")
                    .font(.system(size: 20,weight:.bold))
                    .padding()
            }
            
            
            List {
                //tasksArrayの中身をリストに表示
                //ExampleTaskの中のtaskListをList内にForEachを使って全て表示
                //ExampleTask().taskList
                ForEach(tasksArray){task in
                    Text(task.taskItem)
                }
                
                .onMove { from, to in
                    //リストを並べ替えたときに実行する処理
                    replaceRow(from,to)
                }
                
            }
            //ナビゲーションバーに編集ボタンを追加
            .toolbar(content: {
                EditButton()
            })
            
            .navigationTitle("Task List")//ナビゲーションのタイトル
        }
        .padding()
    }
    // 並び替え処理と並び替え後の保存
    func replaceRow(_ from: IndexSet, _ to: Int) {
        tasksArray.move(fromOffsets: from, toOffset: to) // 配列内での並び替え
        if let encodedArray = try? JSONEncoder().encode(tasksArray) {
            tasksData = encodedArray // エンコードできたらAppStorageに渡す(保存・更新)
        }
    }
}
//タスク追加画面の構造体
struct SecondView: View {
    
    @Environment(\.dismiss) private var dismiss
    //テキストフィールドに入力された文字を格納する変数
    @State private var task:String = ""
    //@State var tasksArray:[Task] = []
    
    //
    @Binding var tasksArray: [Task]
    
    var body: some View {
        
        
        
        //タスクを入力するフィールド
        //        Text("エラー回避用")
        TextField("Enter your task",text:$task )
            .textFieldStyle(.roundedBorder)
            .padding()
        
        //タスク追加ボタン
        Button {
            //ボタンを押した時の処理
            addTask(newTask: task)//入力されたタスクの追加・保存
            task = ""//テキストフィールドの初期化
            print(tasksArray)//tasksArrayの中身にコンソール
        } label: {
            Text("Add")
        }
        .buttonStyle(.borderedProminent)
        .tint(.red)
        .padding()
        
        Spacer()//スペースを埋める
    }
    func addTask(newTask: String) {
        //テキストフィールドが空白ではないときだけ処理
        if !newTask.isEmpty{
            let task = Task(taskItem: newTask)//Taskインスタンス化
            var array = tasksArray //
            array.append(task)//
            
            //エンコードがうまくいったらUserDefalut
            
            if let encoadedData = try? JSONEncoder().encode(array) {
                UserDefaults.standard.setValue(encoadedData, forKey: "TasksData")//保存処理
                tasksArray = array //最新のTaskの配列をtasksArrayに反映
                dismiss()//前の画面に戻る
            }
        }
    }
}

#Preview("SecondView") {
    //SecondView(task)
}

#Preview("FirstView") {
    FirstView()
}

#Preview {
    ContentView()
}
