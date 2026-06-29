//
//  AICGalleryWidgetLiveActivity.swift
//  AICGalleryWidget
//
//  Created by Cemar on 2026-06-29.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct AICGalleryWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct AICGalleryWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: AICGalleryWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension AICGalleryWidgetAttributes {
    fileprivate static var preview: AICGalleryWidgetAttributes {
        AICGalleryWidgetAttributes(name: "World")
    }
}

extension AICGalleryWidgetAttributes.ContentState {
    fileprivate static var smiley: AICGalleryWidgetAttributes.ContentState {
        AICGalleryWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: AICGalleryWidgetAttributes.ContentState {
         AICGalleryWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: AICGalleryWidgetAttributes.preview) {
   AICGalleryWidgetLiveActivity()
} contentStates: {
    AICGalleryWidgetAttributes.ContentState.smiley
    AICGalleryWidgetAttributes.ContentState.starEyes
}
