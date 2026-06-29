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
        guard !query.isEmpty else {
            self.artworks = []
            return
        }
        
        // Using the native artworks/search endpoint with fields filter projections
        guard let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://api.artic.edu/api/v1/artworks/search?q=\(encodedQuery)&fields=id,title,artist_display,image_id,date_display,medium_display,place_of_origin&limit=15") else {
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("iOSApp3/1.0 (Student Academic Project)", forHTTPHeaderField: "User-Agent")
        
        isLoading = true
        defer { isLoading = false }
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let decodedResponse = try JSONDecoder().decode(AICSearchResponse.self, from: data)
            self.artworks = decodedResponse.data
        } catch {
            print("Error downloading database from AIC secure node: \(error)")
        }
    }
}
