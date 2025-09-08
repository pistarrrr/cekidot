//
//  DeadlineSection.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

struct DeadlineSection: View {
    @Binding var selectedDate: Date
    @Binding var selectedTime: Date

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Deadline")
                .font(.title2)
                .fontWeight(.bold)

            HStack(spacing: 12) {
                // Date Picker
                DatePicker(
                    "",
                    selection: $selectedDate,
                    displayedComponents: .date
                )
                .labelsHidden()
//                .frame(maxWidth: .infinity, minHeight: 40, alignment: .center)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.blue)
                )
                .environment(\.colorScheme, .dark) // ✅ teks jadi putih
                .padding(.vertical, 4)

                // Time Picker
                DatePicker(
                    "",
                    selection: $selectedTime,
                    displayedComponents: .hourAndMinute
                )
                .labelsHidden()
                .fixedSize()
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.blue)
                )
                .padding(.vertical, 4)
                .environment(\.colorScheme, .dark) // ✅ teks jadi putih


                Spacer()
            }
        }
    }
}
