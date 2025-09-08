//
//  CekidotApp.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 08/09/25.
//

import SwiftUI

@main
struct CekidotApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ScheduleView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
