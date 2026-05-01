//
//  HomeView.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import SwiftUI
import FirebaseAuth

struct HomeView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @StateObject private var workoutViewModel = WorkoutViewModel()

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Welcome, \(authViewModel.user?.email ?? "User")")
                        .font(.headline)
                }

                Section("Your Workouts") {
                    if workoutViewModel.workouts.isEmpty {
                        Text("No workouts yet. Add your first one!")
                            .foregroundColor(.secondary)
                    } else {
                        ForEach(workoutViewModel.workouts) { workout in
                            WorkoutRowView(workout: workout)
                                .swipeActions {
                                    Button(role: .destructive) {
                                        workoutViewModel.deleteWorkout(workout)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                }
            }
            .navigationTitle("FitLog")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Logout") {
                        authViewModel.logOut()
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        AddWorkoutView()
                            .environmentObject(workoutViewModel)
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .onAppear {
                workoutViewModel.fetchWorkouts()
            }
        }
    }
}
