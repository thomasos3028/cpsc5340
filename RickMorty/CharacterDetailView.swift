//
//  CharacterDetailView.swift
//  RickMorty
//
//  Created by Thomas Shaffer on 4/5/26.
//

import SwiftUI

struct CharacterDetailView: View {
    let character: Character

    var body: some View {
        VStack(spacing: 20) {
            AsyncImage(url: URL(string: character.image)) { image in
                image
                    .resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView()
            }
            .frame(height: 250)

            Text(character.name)
                .font(.largeTitle)
                .bold()

            Text("Status: \(character.status)")
            Text("Species: \(character.species)")
            Text("Gender: \(character.gender)")

            Spacer()
        }
        .padding()
    }
}
