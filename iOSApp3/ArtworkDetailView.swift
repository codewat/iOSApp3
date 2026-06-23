//
//  ArtworkDetailView.swift
//  iOSApp3
//
//  Created by Cemar on 2026-06-18.
//

import Foundation
import SwiftUI

struct ArtworkDetailView: View {
    let artwork: Artwork
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Large Image Display
                AsyncImage(url: artwork.imageUrl) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(12)
                            .shadow(radius: 5)
                    case .failure(_):
                        VStack {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.largeTitle)
                            Text("Unable to load image.")
                        }
                        .frame(maxWidth: .infinity, minHeight: 300)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                    case .empty:
                        ProgressView()
                            .frame(maxWidth: .infinity, minHeight: 300)
                    @unknown default:
                        EmptyView()
                    }
                }
                
                // Artwork Details Section
                VStack(alignment: .leading, spacing: 8) {
                    Text(artwork.title)
                        .font(.title)
                        .bold()
                    
                    Divider()
                        .padding(.vertical, 4)
                    
                    Text("Artist / Origin:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .bold()
                    
                    Text(artwork.artistDisplay ?? "Information not available")
                        .font(.body)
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
