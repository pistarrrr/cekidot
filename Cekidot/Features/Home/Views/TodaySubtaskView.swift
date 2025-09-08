//
//  TodaySubtaskView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct TodaySubtaskView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Today subtask")
                .font(.headline)
                .padding(.horizontal)
            
            VStack(spacing: 12) {
                SubtaskCard(title: "Buat Outline Laporan",
                            time: "08.00 am - 09.00 am",
                            color: .blue.opacity(0.2),
                            systemIcon: "testtube.2",
                            isChecked: true)
                
                SubtaskCard(title: "Download Asset Presentasi",
                            time: "08.00 am - 09.00 am",
                            color: .orange.opacity(0.2),
                            systemIcon: "chart.pie.fill")
                
                SubtaskCard(title: "Mengumpulkan Daftar Pustaka",
                            time: "08.00 am - 09.00 am",
                            color: .pink.opacity(0.2),
                            systemIcon: "book.fill")
            }
            .padding(.horizontal)
        }
    }
}
