//
//  Workout.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import Foundation
import FirebaseFirestore

struct Workout: Identifiable, Codable {
    @DocumentID var id: String?
    var name: String
    var sets: Int
    var reps: Int
    var weight: Double
    var date: Date
}
