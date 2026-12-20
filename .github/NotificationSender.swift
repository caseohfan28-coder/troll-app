import UserNotifications

func sendFakeAppNotification(appName: String, body: String, iconColor: UIColor = .systemBlue) {
    let content = UNMutableNotificationContent()
    content.title = appName // This is what appears in the banner
    content.body = body
    content.sound = .defaultCritical // Makes it loud and urgent
    
    // Trigger immediately
    let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
    let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)
    
    UNUserNotificationCenter.current().add(request)
}