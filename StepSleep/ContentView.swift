//
//  ContentView.swift
//  StepSleep
//
//  Created by Riley Yuasa on 12/17/26.
//

import SwiftUI

struct ContentView: View {
    @State private var model = StepModel()
    
    var body: some View {
        VStack {
            Image(systemName: "figure.walk")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            Text("StepSleep")
                .font(.largeTitle)
                .bold()
            Text("Steps Today: \(model.steps) / \(model.goal)")
                .foregroundStyle(.secondary)
            if model.goalReached {
                Text("Goal reached! 🎉")
            }
            
            Button("Add Step") {
                model.addSteps()
            }
            .buttonStyle(.borderedProminent)
            Button("Reset") {
                model.reset()
            }
            .buttonStyle(.bordered)
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
