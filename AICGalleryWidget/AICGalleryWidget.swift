//
//  AICGalleryWidget.swift
//  AICGalleryWidget
//
//  Created by Cemar on 2026-06-29.
//
import WidgetKit
import SwiftUI

// Struct that represents the data layout needed to render the widget view
struct SimpleEntry: TimelineEntry {
    let date: Date
    let title: String
    let artist: String
}

// Provider that controls the lifecycle and update intervals of the widget
struct Provider: TimelineProvider {
    // Provides a baseline mock entry when the widget is first loaded or in the gallery
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), title: "A Sunday on La Grande Jatte", artist: "Georges Seurat")
    }

    // Provides an immediate snapshot to show transient data in the widget picker area
    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), title: "The Bedroom", artist: "Vincent van Gogh")
        completion(entry)
    }

    // Generates the timeline entries to tell iOS when to update the widget interface
    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []
        let currentDate = Date()
        
        // Creating a static featured display entry matching Chapter 25 widget concepts
        let entry = SimpleEntry(
            date: currentDate,
            title: "The Cliff at Étretat",
            artist: "Claude Monet"
        )
        entries.append(entry)

        // Sets the timeline to refresh or look for new entry cycles after 1 hour
        let nextUpdate = Calendar.current.date(byAdding: .hour, value: 1, to: currentDate)!
        let timeline = Timeline(entries: entries, policy: .after(nextUpdate))
        completion(timeline)
    }
}

// The visual user interface layout of the Widget element on the Home Screen
struct AICGalleryWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Image(systemName: "photo.artframe")
                    .foregroundColor(.blue)
                Text("AIC Featured")
                    .font(.caption)
                    .bold()
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(entry.title)
                .font(.headline)
                .minimumScaleFactor(0.8)
                .lineLimit(2)
            
            Text(entry.artist)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(1)
        }
        .padding()
    }
}

// The root configurations that boots the Widget Extension system
@main
struct AICGalleryWidget: Widget {
    let kind: String = "AICGalleryWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            if #available(iOS 17.0, *) {
                AICGalleryWidgetEntryView(entry: entry)
                    .containerBackground(.fill.tertiary, for: .widget)
            } else {
                AICGalleryWidgetEntryView(entry: entry)
                    .padding()
                    .background()
            }
        }
        .configurationDisplayName("AIC Gallery Widget")
        .description("Displays the current featured artwork from the Art Institute of Chicago.")
        .supportedFamilies([.systemSmall, .systemMedium]) // Allows small and medium blocks
    }
}
