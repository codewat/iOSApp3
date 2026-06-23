//
//  Artwork.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//
import Foundation

// The root response object returned by the Art Institute of Chicago Search API
struct AICSearchResponse: Codable {
    let data: [Artwork]
}

// Represents a single artwork object from the API response
struct Artwork: Codable, Identifiable {
    let id: Int
    let title: String
    let artistDisplay: String?
    let imageId: String?
    
    // Maps the API's snake_case properties to Swift's camelCase naming conventions
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case artistDisplay = "artist_display"
        case imageId = "image_id"
    }
    
    // Computed property that constructs the full dynamic URL for SwiftUI's AsyncImage using the IIIF format
    var imageUrl: URL? {
        guard let imageId = imageId else { return nil }
        return URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/843,/0/default.jpg")
    }
}
