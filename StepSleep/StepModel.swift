//
//  StepModel.swift
//  StepSleep
//
//  Created by Riley Yuasa on 12/17/26.
//

import SwiftUI

@Observable
class StepModel {
    var steps = 0
    let goal = 1000
    var goalReached: Bool {
        steps >= goal
    }
    
    func addSteps() {
        steps += 100
    }
    func reset() {
        steps = 0
    }
}


