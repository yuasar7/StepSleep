//
//  ContentView.swift
//  StepSleep
//
//  Created by Riley Yuasa on 12/17/26.
//

import SwiftUI

struct ContentView: View {
    @State private var steps = 0
    
    var body: some View {
        VStack {
            Image(systemName: "figure.walk")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            Text("StepSleep")
                .font(.largeTitle)
                .bold()
            Text("Steps Today: \(steps)")
                .foregroundStyle(.secondary)
            if steps >= 1000 {
                Text("Goal reached! 🎉")
            }
            
            Button("Add Step") {
                steps += 100
            }
            .buttonStyle(.borderedProminent)
            Button("Reset") {
                steps = 0
            }
            .buttonStyle(.bordered)

        }
        .padding()
    }
}

#Preview {
    ContentView()
}
