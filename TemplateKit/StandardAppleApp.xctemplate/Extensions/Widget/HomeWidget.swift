import WidgetKit
import SwiftUI

struct HomeWidgetEntry: TimelineEntry {
    let date: Date
    let title: String
}

struct HomeWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> HomeWidgetEntry {
        HomeWidgetEntry(date: .now, title: "___PACKAGENAME___")
    }

    func getSnapshot(in context: Context, completion: @escaping (HomeWidgetEntry) -> Void) {
        completion(HomeWidgetEntry(date: .now, title: "___PACKAGENAME___"))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<HomeWidgetEntry>) -> Void) {
        let entry = HomeWidgetEntry(date: .now, title: "___PACKAGENAME___")
        completion(Timeline(entries: [entry], policy: .after(.now.addingTimeInterval(3600))))
    }
}

struct HomeWidgetView: View {
    let entry: HomeWidgetEntry

    var body: some View {
        VStack(alignment: .leading) {
            Text("Home")
                .font(.headline)
            Text(entry.title)
                .font(.caption)
        }
        .padding()
    }
}

struct HomeWidget: Widget {
    let kind = "HomeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: HomeWidgetProvider()) { entry in
            HomeWidgetView(entry: entry)
        }
        .configurationDisplayName("Home")
        .description("Starter widget for ___PACKAGENAME___")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
