//
//  WorkoutViewModel.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine

@MainActor
final class WorkoutViewModel: ObservableObject {
    @Published var workouts: [Workout] = []
    @Published var errorMessage = ""

    private let db = Firestore.firestore()

    private var userId: String? {
        Auth.auth().currentUser?.uid
    }

    func fetchWorkouts() {
        guard let userId = userId else { return }

        db.collection("users")
            .document(userId)
            .collection("workouts")
            .order(by: "date", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                if let error = error {
                    self?.errorMessage = error.localizedDescription
                    return
                }

                self?.workouts = snapshot?.documents.compactMap { document in
                    try? document.data(as: Workout.self)
                } ?? []
            }
    }

    func addWorkout(name: String, sets: Int, reps: Int, weight: Double) {
        guard let userId = userId else { return }

        let workout = Workout(
            name: name,
            sets: sets,
            reps: reps,
            weight: weight,
            date: Date()
        )

        do {
            try db.collection("users")
                .document(userId)
                .collection("workouts")
                .addDocument(from: workout)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func deleteWorkout(_ workout: Workout) {
        guard let userId = userId, let workoutId = workout.id else {
            errorMessage = "Could not delete workout."
            return
        }

        db.collection("users")
            .document(userId)
            .collection("workouts")
            .document(workoutId)
            .delete { error in
                if let error = error {
                    self.errorMessage = error.localizedDescription
                }
            }
    }
}
