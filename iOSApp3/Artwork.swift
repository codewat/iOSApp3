//
//  Artwork.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//

import Foundation

struct AICSearchResponse: Codable {
    let data: [Artwork]
}

struct Artwork: Codable, Identifiable, Hashable {
    let id: Int
    let title: String
    let artistDisplay: String?
    let imageId: String?
    
    let dateDisplay: String?
    let mediumDisplay: String?
    let placeOfOrigin: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case artistDisplay = "artist_display"
        case imageId = "image_id"
        case dateDisplay = "date_display"
        case mediumDisplay = "medium_display"
        case placeOfOrigin = "place_of_origin"
    }
}
