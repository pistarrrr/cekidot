//
//  TaskTypeSection.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

struct TaskTypeSection: View {
    let taskTypes: [String]
    @Binding var selectedTaskType: String

    private let columns = 3

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Task Type")
                .font(.title2)
                .fontWeight(.bold)

            ForEach(0..<(taskTypes.count + columns - 1) / columns, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(0..<columns, id: \.self) { col in
                        let index = row * columns + col
                        if index < taskTypes.count {
                            let type = taskTypes[index]
                            TaskTypeButton(
                                type: type,
                                isSelected: selectedTaskType == type
                            ) {
                                selectedTaskType = type
                            }
                        }
                    }
                    if row * columns + columns > taskTypes.count {
                        Spacer(minLength: 0)
                    }
                }
            }
        }
    }
}

struct TaskTypeButton: View {
    let type: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(type)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(isSelected ? .white : .primary)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(isSelected ? Color.blue : Color.gray.opacity(0.1))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 6)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                )
        }
        .fixedSize()
    }
}
