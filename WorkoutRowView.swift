//
//  WorkoutRowView.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import SwiftUI

struct WorkoutRowView: View {
    let workout: Workout

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(workout.name)
                .font(.headline)

            Text("\(workout.sets) sets × \(workout.reps) reps")
                .foregroundColor(.secondary)

            Text("Weight: \(workout.weight, specifier: "%.1f") lbs")
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 6)
    }
}
