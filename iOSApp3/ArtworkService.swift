//
//  ArtworkService.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//

import Foundation
import Combine

class ArtworkService: ObservableObject {
    @Published var artworks: [Artwork] = []
    @Published var isLoading = false
    
    @MainActor
    func searchArtworks(query: String) async {
        guard !query.isEmpty else { return }
        
        // Encode the query string to safely include it in the URL (e.g., spaces convert to %20)
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://api.artic.edu/api/v1/artworks/search?q=\(encodedQuery)&fields=id,title,artist_display,image_id") else {
            return
        }
        
        isLoading = true
        defer { isLoading = false } // Ensures isLoading is set back to false once the function scope exits
        
        do {
            // Perform asynchronous network request using URLSession
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // Decode the JSON data into our local Swift data models
            let decodedResponse = try JSONDecoder().decode(AICSearchResponse.self, from: data)
            self.artworks = decodedResponse.data
        } catch {
            print("Error fetching data from AIC: \(error)")
        }
    }
}
