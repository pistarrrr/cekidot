//
//  TaskCardView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct TaskCard: View {
    var title: String
    var date: String
    var time: String
    var color: Color
    var systemIcon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: systemIcon)
                .font(.title2)
            
            Text(title).bold()
            
            Spacer()
            
            HStack(spacing: 4) {
                Image(systemName: "calendar")
                Text(date).font(.footnote)
            }
            HStack(spacing: 4) {
                Image(systemName: "clock")
                Text(time).font(.footnote)
            }
        }
        .padding()
        .frame(width: 160, height: 160, alignment: .leading)
        .background(color)
        .cornerRadius(16)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 2, y: 2)
    }
}
