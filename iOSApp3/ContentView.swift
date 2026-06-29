//
//   ContentView.swift
//   iOSApp3
//
//   Created by Cemar on 2026-06-18.
//

import SwiftUI

struct ContentView: View {
    // Linked to our live API service layer
    @StateObject private var service = ArtworkService()
    @State private var query = "painting"
    @State private var showQueryField = false
    
    var body: some View {
        NavigationStack {
            VStack {
                // Displays the active search keyword reminder
                Text("You searched for '\(query)'")
                    .padding(5)
                    .background(Color.blue.opacity(0.2)) // Standard background placeholder
                    .cornerRadius(10)
                
                Group {
                    if service.isLoading {
                        ProgressView("Downloading data from AIC...")
                            .frame(maxHeight: .infinity)
                    } else if service.artworks.isEmpty {
                        ContentUnavailableView(
                            "No Artworks Found",
                            systemImage: "photo.artframe",
                            description: Text("Tap the search button above to explore the collection.")
                        )
                        .frame(maxHeight: .infinity)
                    } else {
                        // Multi-tier list layout matching the textbook navigation style
                        List(service.artworks) { artwork in
                            
                            // Pure NavigationStack implementation passing the object through value mapping
                            NavigationLink(value: artwork) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(artwork.title)
                                        .font(.headline)
                                    
                                    if let artist = artwork.artistDisplay {
                                        Text(artist)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                            // Polished color indicator: Light red if missing image record, light blue if valid image present
                            .listRowBackground(
                                artwork.imageId == nil ? Color.red.opacity(0.05) : Color.blue.opacity(0.05)
                            )
                        }
                    }
                }
                .navigationTitle("AIC Gallery")
                .toolbar {
                    Button("Search the Gallery") {
                        query = ""
                        showQueryField = true
                    }
                    .padding(.horizontal)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.blue, lineWidth: 2)
                    )
                }
                // Alert with text field that triggers the real network download action
                .alert("Search the Gallery", isPresented: $showQueryField) {
                    TextField("Search terms (e.g., Monet, tiger)", text: $query)
                    Button("Search") {
                        Task {
                            // Asynchronously download data from the REST API using the query input
                            await service.searchArtworks(query: query)
                        }
                    }
                    Button("Cancel", role: .cancel) { }
                }
                // Definitive single-point destination routing for pure NavigationStack patterns
                .navigationDestination(for: Artwork.self) { artwork in
                    ArtworkDetailView(artwork: artwork)
                }
            }
        }
        .onAppear {
            // Initial download on launch so the screen isn't blank
            Task {
                await service.searchArtworks(query: query)
            }
        }
    }
}

#Preview {
    ContentView()
}

struct WebIndicatorView: View {
    let title: String

    var body: some View {
        HStack {
            Text(title)
            Spacer()
            Image(systemName: "rectangle.portrait.and.arrow.right.fill")
                .font(.footnote)
        }
    }
}
