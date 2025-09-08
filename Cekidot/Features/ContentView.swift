//
//  ContentView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 08/09/25.
//

import SwiftUI
import CoreData


struct ContentView: View {
    var body: some View {
        Text("Hello, World!")
        NewTaskView()
    }
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
