//
//  ContentView.swift
//  concurrency_task
//
//  Created by kalaivani on 09/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var counter = 0
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
            Text("Counter: \(counter)")
                .font(.title)
            
            Button("Increment Slowly") {
                for _ in 1...5_000_000 {
                    counter += 1
                }
            }
            Button("Increment Quickly") {
                DispatchQueue.global().async {
                    var localCount = counter
                    
                    for _ in 1...5_000_000 {
                        localCount += 1
                        DispatchQueue.main.async {
                            counter = localCount
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
    
}

