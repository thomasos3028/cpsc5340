//
//  AddWorkoutView.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import SwiftUI

struct AddWorkoutView: View {
    @EnvironmentObject var workoutViewModel: WorkoutViewModel
    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var sets = ""
    @State private var reps = ""
    @State private var weight = ""

    var body: some View {
        Form {
            Section("Workout Info") {
                TextField("Exercise Name", text: $name)
                TextField("Sets", text: $sets)
                    .keyboardType(.numberPad)
                TextField("Reps", text: $reps)
                    .keyboardType(.numberPad)
                TextField("Weight", text: $weight)
                    .keyboardType(.decimalPad)
            }

            Button("Save Workout") {
                let setsNumber = Int(sets) ?? 0
                let repsNumber = Int(reps) ?? 0
                let weightNumber = Double(weight) ?? 0

                workoutViewModel.addWorkout(
                    name: name,
                    sets: setsNumber,
                    reps: repsNumber,
                    weight: weightNumber
                )

                dismiss()
            }
            .disabled(name.isEmpty || sets.isEmpty || reps.isEmpty || weight.isEmpty)
        }
        .navigationTitle("Add Workout")
    }
}
