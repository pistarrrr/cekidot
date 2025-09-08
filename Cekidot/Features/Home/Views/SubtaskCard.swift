//
//  SubtaskCard.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct SubtaskCard: View {
    var title: String
    var time: String
    var color: Color
    var systemIcon: String
    var isChecked: Bool = false
    
    var body: some View {
        HStack {
            Image(systemName: isChecked ? "checkmark.square.fill" : "square")
                .foregroundColor(.black)
            VStack(alignment: .leading) {
                Text(title).bold()
                HStack {
                    Image(systemName: "clock")
                    Text(time)
                        .font(.footnote)
                }
                .foregroundColor(.black.opacity(0.7))
            }
            Spacer()
            Image(systemName: systemIcon)
                .font(.title2)
        }
        .padding()
        .background(color)
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 5, x: 2, y: 2)
    }
}
