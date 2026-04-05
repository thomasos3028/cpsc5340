//
//  CharacterModel.swift
//  RickMorty
//
//  Created by Thomas Shaffer on 4/5/26.
//
import Foundation

struct CharacterResponse: Codable {
    let results: [Character]
}

struct Character: Codable, Identifiable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let gender: String
    let image: String
}
