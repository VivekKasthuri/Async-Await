//
//  ContentView.swift
//  Example
//
//  Created by Vivekvardhan Kasthuri on 10/5/25.
//

import SwiftUI

struct ContentView: View {
    @State private var isDisabled: Bool = false
    var body: some View {
        
        VStack(alignment: .center, spacing: 40.0) {
            ScrollView(.horizontal) {
                HStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                }
                .padding([.leading, .trailing])
            }
            .padding(.top, 80.0)
                
            Text("Hello, world!")
                .padding(.leading, 20.0)
            
            Spacer()
            
            PrimaryButtonView(title: "Login", action: {
                print("clicked")
                isDisabled = true
            }, font: .title, isDisabled: $isDisabled)
        }
        .padding()
    }
    
}

#Preview {
    ContentView()
}
