//
//  NotificationManager.swift
//  LocalNotificationMidium
//
//  Created by anshu Li on 04/08/25.
//

import SwiftUI

struct NotificationManager {

    public static var shared: NotificationManager = {
        let instance = NotificationManager()
        
        return instance
    }()
    
    private init() {}
    
    private static var coreDataViewModel: CoreDataViewModel = CoreDataViewModel()

    public static func requirePermissions() {
        //
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { status, error in
            if !status, let error = error {
                fatalError("Error request not done(\(error.localizedDescription))")
            }
        }
    }
    
    public static func addNotification(id: UUID, title: String, subtitle: String, body: String, date: Date){
        let content = UNMutableNotificationContent()
        content.title = title
        content.subtitle = subtitle
        content.body = body
        content.sound = UNNotificationSound.default
        
        let warningDate = date.addingTimeInterval(-600)
        let notificationDate: DateComponents = Calendar.current.dateComponents([.minute, .hour, .day, .month, .year], from: warningDate)
        
        let trigger =  UNCalendarNotificationTrigger(dateMatching: notificationDate, repeats: false)
        let request = UNNotificationRequest(identifier: id.uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request)
        coreDataViewModel.createNotification(id: id, date: warningDate)
    }
    
    public static func deleteSheduledNotification(notification: Notification){
        if let id = notification.id?.uuidString{
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [id])
        }
        
        coreDataViewModel.deleteNotification(notification: notification)
    }
    
    public static func deleteAllSheduledNotification(){
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
        
        coreDataViewModel.deleteAllNotification()
    }
    
}



