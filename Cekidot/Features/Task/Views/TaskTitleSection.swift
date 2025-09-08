//
//  TaskTitleSelection.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

struct TaskTitleSection: View {
    @Binding var taskTitle: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Task Title")
                .font(.title2)
                .fontWeight(.bold)

            TextField("Ex. Laporan Praktikum", text: $taskTitle)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, 4)
        }
    }
}
