//
//  ContentView.swift
//  LocalNotificationMidium
//
//  Created by anshu Li on 04/08/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var date = Date()
    @ObservedObject var viewModel = CoreDataViewModel()
    
    var body: some View {
        VStack {
            DatePicker("Select date", selection: $date)
                .padding(.bottom,30)
            HStack(spacing: 30){
                Button(action: {
                    let id : UUID = UUID()
                    NotificationManager.addNotification(id: id, title: "Created Notification", subtitle: "", body: "", date: date)
                    viewModel.getNotications()
                }, label: {
                    Image(systemName: "plus")
                })
                
                Button(action: {
                    viewModel.deleteAllNotification()
                    viewModel.getNotications()
                }, label: {
                    Image(systemName: "trash.fill")
                })
            }
            
            List(viewModel.notification){
                notification in
                Section{
                    VStack{
                        Text("ID: \(notification.id!)")
                            .padding()
                        Text("Data: \(notification.date!)")
                    }
                }
                .swipeActions{
                    Button(role: .destructive, action: {
                        NotificationManager.deleteSheduledNotification(notification: notification)
                    }, label: {
                        Image(systemName: "trash")
                    })
                }
            }
        }
        .onAppear(){
            viewModel.getNotications()
            NotificationManager.requirePermissions()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
