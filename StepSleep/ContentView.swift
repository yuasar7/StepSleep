//
//  ContentView.swift
//  StepSleep
//
//  Created by Riley Yuasa on 12/17/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "figure.walk")
                .font(.system(size: 60))
                .foregroundStyle(.green)
            Text("StepSleep")
                .font(.largeTitle)
                .bold()
            Text("Steps Today: 0")
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
