//
// FavoritesView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.
//

import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                if favorites.favoriteCities.isEmpty &&
                    favorites.favoriteHobbies.isEmpty &&
                    favorites.favoriteBooks.isEmpty {
                    
                    ContentUnavailableView(
                        "No Favorites Yet",
                        systemImage: "heart",
                        description: Text("Add cities, hobbies, or books to see them here.")
                    )
                } else {
                    List {
                        if !favorites.favoriteCities.isEmpty {
                            Section("Cities") {
                                ForEach(favorites.favoriteCities) { city in
                                    CityCardView(city: city)
                                        .listRowInsets(EdgeInsets())
                                        .listRowSeparator(.hidden)
                                        .padding(.vertical, 6)
                                }
                            }
                        }
                        
                        if !favorites.favoriteHobbies.isEmpty {
                            Section("Hobbies") {
                                ForEach(favorites.favoriteHobbies) { hobby in
                                    HobbyRowView(hobby: hobby)
                                }
                            }
                        }
                        
                        if !favorites.favoriteBooks.isEmpty {
                            Section("Books") {
                                ForEach(favorites.favoriteBooks) { book in
                                    BookRowView(book: book)
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Favorites")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    FavoritesView()
        .environmentObject(FavoritesViewModel())
}
