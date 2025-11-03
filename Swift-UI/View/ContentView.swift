//
//  ContentView.swift
//  Swift-UI
//
//  Created by HUON Roland on 03/11/2025.
//

import SwiftUI

struct ContentView: View {
    @State var viewModel = ViewModel()
    
    func Reset(){
        viewModel.counter = 1
    }
    
    func addCount(){
        viewModel.counter += 1
    }
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Count \(viewModel.counter)")
                .foregroundColor(.red)
                .bold()
                .background(.yellow)
                .multilineTextAlignment(.center)
            List{
                ForEach(viewModel.todo ?? []){ todo in
                    Text("Todo: \(todo.title)")
                }
            }
            HStack{
                Button("Reset", action: Reset)
                Button("+1", action: addCount)
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .task(){
            await viewModel.fetchTodo()
        }
    }
}

#Preview {
    ContentView()
}
