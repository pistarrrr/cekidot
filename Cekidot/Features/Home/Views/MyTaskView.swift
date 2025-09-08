//
//  MyTaskView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct MyTaskView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("My Task")
                .font(.headline)
                .padding(.horizontal)
            
            HStack(spacing: 12) {
                TaskCard(title: "Presentasi Komponen UI",
                         date: "12 Sept 2025",
                         time: "09.00 am",
                         color: .orange.opacity(0.2),
                         systemIcon: "chart.pie")
                
                TaskCard(title: "Skripsi",
                         date: "12 Sept 2025",
                         time: "09.00 am",
                         color: .green.opacity(0.2),
                         systemIcon: "graduationcap.fill")
            }
            .padding(.horizontal)
        }
    }
}
