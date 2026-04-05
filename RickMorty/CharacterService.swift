//
//  CharacterService.swift
//  RickMorty
//
//  Created by Thomas Shaffer on 4/5/26.
//
import Foundation

final class CharacterService {
    func fetchCharacters() async throws -> CharacterResponse {
        let url = URL(string: "https://rickandmortyapi.com/api/character")!

        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode(CharacterResponse.self, from: data)
    }
}
