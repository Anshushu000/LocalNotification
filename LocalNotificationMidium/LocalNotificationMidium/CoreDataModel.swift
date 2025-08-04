//
//  NotificationModel.swift
//  LocalNotificationMidium
//
//  Created by anshu Li on 04/08/25.
//

import Foundation
import CoreData

class CoreDataModel{
    public static let shared = CoreDataModel()
    
    private let persistentContainer: NSPersistentContainer
    
    public var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    private init() {
        persistentContainer = NSPersistentContainer(name: "Model")
        persistentContainer.loadPersistentStores(completionHandler: { _, error in
            if let error = error {
                fatalError("Error to load:(\(error.localizedDescription))")
            }
        })
    }
    
    public func saveContext() {
        if viewContext.hasChanges {
            do {
                try viewContext.save()
            }
            catch {
                print("Error save: (\(error.localizedDescription))")
            }
        }
    }
    
    public func fetchNotifications() -> [Notification] {
        let fetchRequest: NSFetchRequest<Notification> = Notification.fetchRequest()
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result
        }
        catch {
            print("Error to fetch: (\(error.localizedDescription))")
            return []
        }
    }
    
    public func createNotification(id: UUID, date: Date) -> Notification {
        let notification: Notification = Notification(context: viewContext)
        notification.id = id
        notification.date = date
        saveContext()
        
        return notification
    }
    
    public func deleteNotification(notification: Notification) {
        viewContext.delete(notification)
        saveContext()
    }
    
    public func deleteAllNotification(){
        let fetchRequest: NSFetchRequest<NSFetchRequestResult> = NSFetchRequest(entityName: "Notification")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        _ = try? viewContext.execute(deleteRequest)
    }
}
