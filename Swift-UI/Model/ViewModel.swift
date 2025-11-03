//
//  ObservableView.swift
//  Swift-UI
//
//  Created by HUON Roland on 03/11/2025.
//
import SwiftUI

@Observable
class ViewModel {
    var counter: Int = 1
    var todo: [Todo]?
    
    func fetchTodo() async {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/todos/") else {
            return
        }
        do{
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return
            }
            let decoded = try JSONDecoder().decode([Todo].self, from:data)
            self.todo = decoded
        } catch{
            
        }
    }
}
