//
//  CharacterViewModel.swift
//  RickMorty
//
//  Created by Thomas Shaffer on 4/5/26.
//

import Foundation
import Combine

@MainActor
final class CharacterViewModel: ObservableObject {
    @Published var characters: [Character] = []
    @Published var errorMessage: String?

    private let service = CharacterService()

    func loadCharacters() async {
        do {
            let response = try await service.fetchCharacters()
            characters = response.results
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
