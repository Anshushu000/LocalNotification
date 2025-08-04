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
            
            Button(action: {
                let id : UUID = UUID()
                viewModel.createNotification(id: id, date: date)
                NotificationManager.addNotification(id: id, title: "Created Notification", subtitle: "", body: "", date: date)
            }, label: {
                Image(systemName: "plus")
            })
        }
        .onAppear(){
            viewModel.getNotications()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
