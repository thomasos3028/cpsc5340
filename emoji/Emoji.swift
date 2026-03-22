//
//  Emoji.swift
//  emoji
//
//  Created by Thomas Shaffer on 3/22/26.
//

import Foundation

struct Emoji: Identifiable {
    let id = UUID()
    let symbol: String
    var count: Int
}
