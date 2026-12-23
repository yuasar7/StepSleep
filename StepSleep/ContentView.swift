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
            
            if model.isLoading {
                ProgressView()
            } else {
                Text("This Week")
                ForEach(model.week) { day in
                    HStack {
                        Text(day.day)
                        Spacer()
                        Text(day.steps, format: .number)
                    }
                }

                HStack {
                    Text("Week Total")
                    Spacer()
                    Text(model.weekTotal, format: .number)
                }
                
                HStack {
                    Text("Week Average")
                    Spacer()
                    Text(model.weekAverage, format: .number)
                }
                
                if let best = model.bestDay {
                    Text("Best day: \(best.day) (\(best.steps))")
                }
            }
            
        }
        .padding()
        .task { await model.loadWeek() }
    }
}

#Preview {
    ContentView()
}
