import SwiftUI
import WidgetKit

// Home-screen widget: weekly goal and streak. Not in the Xcode project yet:
// see docs/ios_health_and_widget_setup.md. The app writes the texts
// (GoalWidgetContent in Dart, same keys) for this week, next week and any
// later week into the App Group; the widget picks one from the stored Monday.

private let appGroup = "group.com.primallift.app"

struct GoalEntry: TimelineEntry {
    let date: Date
    let title: String
    let progress: String
    let streak: String
}

private func isFrench() -> Bool {
    Locale.preferredLanguages.first?.hasPrefix("fr") ?? false
}

private func weekStart(_ data: UserDefaults?) -> Date? {
    guard let raw = data?.string(forKey: "goal_week_start") else { return nil }
    let parser = DateFormatter()
    parser.calendar = Calendar(identifier: .gregorian)
    parser.locale = Locale(identifier: "en_US_POSIX")
    parser.timeZone = .current
    parser.dateFormat = "yyyy-MM-dd"
    return parser.date(from: raw)
}

private func entry(at date: Date) -> GoalEntry {
    let data = UserDefaults(suiteName: appGroup)
    guard let start = weekStart(data), let title = data?.string(forKey: "goal_title") else {
        return GoalEntry(
            date: date,
            title: isFrench() ? "Objectif de la semaine" : "Weekly goal",
            progress: isFrench() ? "Ouvrez PrimalLift pour voir votre semaine." : "Open PrimalLift to see your week.",
            streak: ""
        )
    }
    let calendar = Calendar.current
    let days = calendar.dateComponents([.day], from: start, to: calendar.startOfDay(for: date)).day ?? 0
    let weeks = days >= 0 ? days / 7 : -1
    func get(_ key: String) -> String { data?.string(forKey: key) ?? "" }
    switch weeks {
    case ...0:
        return GoalEntry(date: date, title: title, progress: get("goal_progress_now"), streak: get("goal_streak_now"))
    case 1:
        return GoalEntry(date: date, title: title, progress: get("goal_progress_next"), streak: get("goal_streak_next"))
    default:
        return GoalEntry(date: date, title: title, progress: get("goal_progress_later"), streak: "")
    }
}

struct GoalProvider: TimelineProvider {
    func placeholder(in context: Context) -> GoalEntry {
        GoalEntry(date: Date(), title: "Weekly goal", progress: "2 / 3", streak: "")
    }

    func getSnapshot(in context: Context, completion: @escaping (GoalEntry) -> Void) {
        completion(entry(at: Date()))
    }

    // One entry now and one at each of the next two Mondays, so a new week
    // shows without opening the app.
    func getTimeline(in context: Context, completion: @escaping (Timeline<GoalEntry>) -> Void) {
        let now = Date()
        var entries = [entry(at: now)]
        if let start = weekStart(UserDefaults(suiteName: appGroup)) {
            for weeks in 1...2 {
                if let next = Calendar.current.date(byAdding: .day, value: 7 * weeks, to: start), next > now {
                    entries.append(entry(at: next))
                }
            }
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct GoalWidgetView: View {
    let entry: GoalEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(entry.title)
                .font(.footnote)
                .foregroundColor(Color(red: 0.63, green: 0.63, blue: 0.67))
                .lineLimit(1)
            Text(entry.progress)
                .font(.headline)
                .foregroundColor(.white)
                .lineLimit(2)
            if !entry.streak.isEmpty {
                Text(entry.streak)
                    .font(.subheadline)
                    .foregroundColor(Color(red: 1.0, green: 0.62, blue: 0.04))
                    .lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .widgetBackground(Color(red: 0.043, green: 0.043, blue: 0.051))
    }
}

private extension View {
    @ViewBuilder
    func widgetBackground(_ color: Color) -> some View {
        if #available(iOSApplicationExtension 17.0, *) {
            containerBackground(color, for: .widget)
        } else {
            padding().background(color)
        }
    }
}

@main
struct PrimalLiftGoalWidget: Widget {
    // Must match HomeWidgetGateway's iOS name in Dart.
    let kind = "PrimalLiftGoalWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: GoalProvider()) { entry in
            GoalWidgetView(entry: entry)
        }
        .configurationDisplayName(isFrench() ? "Objectif de la semaine" : "Weekly goal")
        .description(isFrench() ? "Vos jours d'entraînement de la semaine et votre série." : "Your training days this week and your streak.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
