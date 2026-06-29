//
//  ArtworkDetailView.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//

import SwiftUI

struct ArtworkDetailView: View {
    let artwork: Artwork
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Image Display Container using the clean book-inspired pattern
                if let imageId = artwork.imageId, !imageId.isEmpty {
                    // We build the absolute stable resolution rendering path string matching IIIF specs
                    AsyncImage(url: URL(string: "https://www.artic.edu/iiif/2/\(imageId)/full/843,/0/default.jpg")) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .cornerRadius(12)
                                .shadow(radius: 5)
                        case .failure(_):
                            // Safe fallback design block to display technical details cleanly without crashing
                            VStack(spacing: 12) {
                                Image(systemName: "photo.on.rectangle.angled")
                                    .font(.system(size: 48))
                                    .foregroundColor(.secondary)
                                Text("Public digital record loaded")
                                    .font(.headline)
                                    .foregroundColor(.secondary)
                                Text("Object archive identifier:\n\(imageId)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .multilineTextAlignment(.center)
                            }
                            .frame(maxWidth: .infinity, minHeight: 250)
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(12)
                        case .empty:
                            ProgressView("Streaming structural data...")
                                .frame(maxWidth: .infinity, minHeight: 250)
                        @unknown default:
                            EmptyView()
                        }
                    }
                } else {
                    VStack(spacing: 12) {
                        Image(systemName: "photo.on.rectangle.angled")
                            .font(.system(size: 48))
                            .foregroundColor(.secondary)
                        Text("No digital image available")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, minHeight: 250)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                }
                
                // Detailed Meta-Information Section matching standard project requirements
                VStack(alignment: .leading, spacing: 12) {
                    Text(artwork.title)
                        .font(.title2)
                        .bold()
                    
                    Divider()
                    
                    Group {
                        DetailRow(label: "Artist / Origin:", value: artwork.artistDisplay ?? "Unknown Artist")
                        DetailRow(label: "Location Made:", value: artwork.placeOfOrigin ?? "Information not available")
                        DetailRow(label: "Date Created:", value: artwork.dateDisplay ?? "Unknown Date")
                        DetailRow(label: "Medium Material:", value: artwork.mediumDisplay ?? "Not specified")
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(12)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
            }
            .padding()
        }
        .navigationTitle("Artwork Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Subview layout component placed cleanly outside the main view struct
struct DetailRow: View {
    let label: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
                .bold()
            Text(value)
                .font(.body)
        }
        .padding(.vertical, 4)
    }
}
