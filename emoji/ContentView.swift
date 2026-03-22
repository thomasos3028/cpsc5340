//
//  ContentView.swift
//  emoji
//
//  Created by Thomas Shaffer on 3/22/26.
//

import SwiftUI

struct ContentView: View {
    
    @State private var emojis: [Emoji] = [
        Emoji(symbol: "😂", count: 0),
        Emoji(symbol: "😜", count: 0),
        Emoji(symbol: "🙂", count: 0),
        Emoji(symbol: "🤓", count: 0),
        Emoji(symbol: "😅", count: 0)
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(emojis.indices, id: \.self) { index in
                    HStack {
                        Text("\(emojis[index].symbol) Counter: \(emojis[index].count)")
                        
                        Spacer()
                        
                        Button("+") {
                            emojis[index].count += 1
                        }
                        .buttonStyle(.bordered)
                        
                        Button("-") {
                            emojis[index].count -= 1
                        }
                        .buttonStyle(.bordered)
                    }
                    .padding(.vertical, 5)
                }
            }
            .navigationTitle("Emoji Counter")
        }
    }
}

#Preview {
    ContentView()
}
