//
//  StepModel.swift
//  StepSleep
//
//  Created by Riley Yuasa on 12/17/26.
//

import Foundation
import Observation

@Observable
class StepModel {
    var steps = 0
    let goal = 8000
    
    var week: [DaySteps] = []
    var isLoading = true
    
    var weekTotal: Int {
        var total = 0
        for day in week {
            total += day.steps
        }
        return total
    }
    
    var weekAverage: Int {
        week.isEmpty ? 0 : weekTotal / week.count
    }
    
    var bestDay: DaySteps? {
        var best: DaySteps? = nil
//DaySteps = ("day", steps)
//best = nil -> empty box, no card yet
        for day in week {
// day = ("Mon", 6500)
            if best == nil || day.steps > best!.steps {
                best = day
            }
        }
        return best
    }
    
    var goalReached: Bool {
        steps >= goal
    }
    
    func addSteps() {
        steps += 1000
    }
    
    func reset() {
        steps = 0
    }
    
    func loadWeek() async {
        isLoading = true
        try? await Task.sleep(for: .seconds(2))
        week = [
            DaySteps(day: "Mon", steps: 6500),
            DaySteps(day: "Tue", steps: 8200),
            DaySteps(day: "Wed", steps: 3000),
            DaySteps(day: "Thu", steps: 2500),
            DaySteps(day: "Fri", steps: 7500),
            DaySteps(day: "Sat", steps: 8500),
            DaySteps(day: "Sun", steps: 9500)
        ]
        isLoading = false
    }
}


