//
//  TimeUntilEndOfDayWidget.swift
//  widgets
//
//  Created by Adon Omeri on 2/1/2026.
//

import SwiftUI
import WidgetKit

struct SimpleEntry: TimelineEntry {
	let date: Date
	let endDate: Date
}

struct Provider: TimelineProvider {
	func placeholder(in _: Context) -> SimpleEntry {
		SimpleEntry(date: .now, endDate: .now.addingTimeInterval(3600))
	}

	func getSnapshot(in _: Context, completion: @escaping (SimpleEntry) -> Void) {
		completion(SimpleEntry(date: .now, endDate: .now.addingTimeInterval(3600)))
	}

	func getTimeline(in _: Context, completion: @escaping (Timeline<SimpleEntry>) -> Void) {
		let now = Date()
		let endOfDay = Calendar.current.startOfDay(for: now).addingTimeInterval(86400)
		let entry = SimpleEntry(date: now, endDate: endOfDay)

		let timeline = Timeline(entries: [entry], policy: .after(endOfDay))
		completion(timeline)
	}
}

struct TimeUntilEndOfDayWidgetView: View {
	let entry: SimpleEntry

	var body: some View {
		ZStack(alignment: .center) {
			Text(entry.endDate, style: .timer)
				.fontDesign(.monospaced)
				.contentTransition(.numericText())
				.font(.title)
		}
	}
}

struct TimeUntilEndOfDayWidget: Widget {
	let kind: String = "TimeUntilEndOfDayWidget"

	var body: some WidgetConfiguration {
		StaticConfiguration(kind: kind, provider: Provider()) { entry in
			TimeUntilEndOfDayWidgetView(entry: entry)
				.containerBackground(.clear, for: .widget)
		}

		.configurationDisplayName("Time Until End Of Day")
		.description("Counts down until the end of the day.")
	}
}

#Preview(as: .accessoryRectangular) {
	TimeUntilEndOfDayWidget()
} timeline: {
	let now = Date()
	SimpleEntry(
		date: Date().addingTimeInterval(0),
		endDate: Calendar.current.date(byAdding: .day, value: 1, to: Calendar.current.startOfDay(for: now))!
	)
	SimpleEntry(
		date: Date().addingTimeInterval(100),
		endDate: Calendar.current.date(byAdding: .day, value: 1, to: Calendar.current.startOfDay(for: now))!
	)
}
