//
//  ContentView.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var service = ArtworkService()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Group {
                if service.isLoading {
                    ProgressView("Searching...")
                } else if service.artworks.isEmpty {
                    ContentUnavailableView(
                        "Search Artworks",
                        systemImage: "photo.artframe",
                        description: Text("Type in the search bar above to look up pieces.")
                    )
                } else {
                    List(service.artworks) { artwork in
                        // Navigates to the Detail View when a row is tapped
                        NavigationLink(destination: ArtworkDetailView(artwork: artwork)) {
                            HStack(spacing: 16) {
                                // AsyncImage handles downloading the thumbnail
                                AsyncImage(url: artwork.imageUrl) { phase in
                                    switch phase {
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    case .failure(_), .empty:
                                        Color.gray.opacity(0.2) // Placeholder during loading states or on failure
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(artwork.title)
                                        .font(.headline)
                                        .lineLimit(1)
                                    
                                    Text(artwork.artistDisplay ?? "Unknown Artist")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                        .lineLimit(1)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            }
            .navigationTitle("AIC Gallery")
            .searchable(text: $searchText, prompt: "Search artworks (e.g., Monet, Picasso)")
            // Triggers the search query asynchronously every time the user types
            .onChange(of: searchText) { oldValue, newValue in
                Task {
                    await service.searchArtworks(query: newValue)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
