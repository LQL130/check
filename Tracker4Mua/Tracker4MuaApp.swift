import SwiftUI
import UserNotifications

@main
struct Tracker4MuaApp: App {
    init() {
        NotificationManager.shared.requestPermissionAndSchedule()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .ignoresSafeArea()
                .preferredColorScheme(.dark)
        }
    }
}

final class NotificationManager {
    static let shared = NotificationManager()

    func requestPermissionAndSchedule() {
        let center = UNUserNotificationCenter.current()
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            guard granted else { return }
            self.scheduleReminder(
                id: "tracker-morning-08h",
                hour: 8,
                minute: 0,
                title: "🍂 Tracker 4 Mùa — Khởi đầu ngày mới",
                body: "Xem thời khóa biểu và mục tiêu hôm nay để giữ chuỗi thói quen nhé!"
            )
            self.scheduleReminder(
                id: "tracker-evening-21h",
                hour: 21,
                minute: 0,
                title: "🌙 Tracker 4 Mùa — Tổng kết cuối ngày",
                body: "Đánh dấu công việc & thói quen đã hoàn thành trong hôm nay."
            )
        }
    }

    private func scheduleReminder(id: String, hour: Int, minute: Int, title: String, body: String) {
        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [id])

        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        var comps = DateComponents()
        comps.hour = hour
        comps.minute = minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: true)
        let req = UNNotificationRequest(identifier: id, content: content, trigger: trigger)
        center.add(req, withCompletionHandler: nil)
    }
}
