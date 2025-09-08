//
//  TaskDescription.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

struct TaskDescriptionSection: View {
    @Binding var taskDescription: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Task Description")
                .font(.title2)
                .fontWeight(.bold)

            ZStack(alignment: .topLeading) {
                TextEditor(text: $taskDescription)
                    .frame(minHeight: 120)
                    .padding(12)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )

                if taskDescription.isEmpty {
                    Text("Ex. Laporan Praktikum komputer jaringan bagian topologi jaringan dengan deadline 7 hari kedepan")
                        .foregroundColor(.gray)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 20)
                }
            }
        }
    }
}
