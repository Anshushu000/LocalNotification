//
//  NotificationViewModel.swift
//  LocalNotificationMidium
//
//  Created by anshu Li on 04/08/25.
//

import Foundation


class CoreDataViewModel: ObservableObject{
    @Published public var notification: [Notification] = []
    
    public func getNotications(){
        notification = CoreDataModel.shared.fetchNotifications()
    }
    
    public func createNotification(id: UUID, date: Date){
        let newNotification: Notification = CoreDataModel.shared.createNotification(id: id, date: date)
        self.notification.append(newNotification)
    }
    
    public func deleteNotification(notification: Notification){
        CoreDataModel.shared.deleteNotification(notification: notification)
    }
    
    public func deleteAllNotification(){
        CoreDataModel.shared.deleteAllNotification()
    }
    
}
