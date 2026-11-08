import AppKit
import MemoCore
import SwiftUI

enum ReminderDates {
    static func todayLater(from now: Date = Date()) -> Date {
        let calendar = Calendar.current
        let plusTwo = calendar.date(byAdding: .hour, value: 2, to: now) ?? now.addingTimeInterval(7200)
        if calendar.isDate(plusTwo, inSameDayAs: now) { return plusTwo }
        let late = calendar.date(bySettingHour: 23, minute: 30, second: 0, of: now) ?? plusTwo
        return late > now ? late : now.addingTimeInterval(30 * 60)
    }

    static func tomorrow(from now: Date = Date()) -> Date {
        let calendar = Calendar.current
        let day = calendar.date(byAdding: .day, value: 1, to: now) ?? now.addingTimeInterval(86400)
        return calendar.date(bySettingHour: 9, minute: 0, second: 0, of: day) ?? day
    }

    static func snooze(_ minutes: Int, from now: Date = Date()) -> Date {
        now.addingTimeInterval(TimeInterval(minutes * 60))
    }

    static func label(for memo: Memo, now: Date = Date()) -> String? {
        if memo.reminderState == .ringing { return tr("提醒正在响铃", "Reminder ringing") }
        if memo.reminderState == .acknowledged { return tr("已提醒", "Reminded") }
        guard let date = memo.effectiveReminderDate else { return nil }
        let calendar = Calendar.current
        let time = date.formatted(date: .omitted, time: .shortened)
        if calendar.isDateInToday(date) { return tr("今天 \(time)", "Today \(time)") }
        if calendar.isDateInTomorrow(date) { return tr("明天 \(time)", "Tomorrow \(time)") }
        return date.formatted(.dateTime.month(.defaultDigits).day().hour().minute())
    }
}

@MainActor
enum ReminderPrompt {
    static func chooseDate(current: Date?) -> Date? {
        let picker = NSDatePicker(frame: NSRect(x: 0, y: 0, width: 250, height: 28))
        picker.datePickerStyle = .textFieldAndStepper
        picker.datePickerElements = [.yearMonthDay, .hourMinute]
        picker.minDate = Date().addingTimeInterval(60)
        picker.dateValue = max(current ?? Date().addingTimeInterval(3600), picker.minDate ?? Date())
        picker.setAccessibilityLabel(tr("提醒日期和时间", "Reminder date and time"))
        let alert = NSAlert()
        alert.messageText = tr("选择提醒时间", "Choose Reminder Time")
        alert.informativeText = tr("提醒只会触发一次。", "This reminder will occur once.")
        alert.accessoryView = picker
        alert.addButton(withTitle: tr("设置提醒", "Set Reminder"))
        alert.addButton(withTitle: tr("取消", "Cancel"))
        alert.window.level = NSWindow.Level(rawValue: NSWindow.Level.floating.rawValue + 2)
        NSApp.activate(ignoringOtherApps: true)
        return alert.runModal() == .alertFirstButtonReturn ? picker.dateValue : nil
    }

    static func present(for memo: Memo, store: MemoStore) {
        if let date = chooseDate(current: memo.effectiveReminderDate) {
            store.setReminder(memo.id, date: date)
        }
    }
}

struct ReminderMenuItems: View {
    let memo: Memo
    @ObservedObject var store: MemoStore

    var body: some View {
        Button(tr("今天稍后", "Later Today")) { store.setReminder(memo.id, date: ReminderDates.todayLater()) }
        Button(tr("明天 09:00", "Tomorrow 09:00")) { store.setReminder(memo.id, date: ReminderDates.tomorrow()) }
        Button(tr("选择日期和时间…", "Choose Date and Time…")) {
            if let date = ReminderPrompt.chooseDate(current: memo.effectiveReminderDate) {
                store.setReminder(memo.id, date: date)
            }
        }
        if memo.reminderState != .none {
            Divider()
            Menu(tr("稍后提醒", "Snooze")) {
                Button(tr("10 分钟后", "In 10 Minutes")) { store.snoozeReminder(memo.id, until: ReminderDates.snooze(10)) }
                Button(tr("30 分钟后", "In 30 Minutes")) { store.snoozeReminder(memo.id, until: ReminderDates.snooze(30)) }
                Button(tr("1 小时后", "In 1 Hour")) { store.snoozeReminder(memo.id, until: ReminderDates.snooze(60)) }
                Button(tr("明天", "Tomorrow")) { store.snoozeReminder(memo.id, until: ReminderDates.tomorrow()) }
            }
            Button(tr("取消提醒", "Cancel Reminder")) { store.cancelReminder(memo.id) }
        }
    }
}
