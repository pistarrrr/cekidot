//
//  AddTaskView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

import SwiftUI

struct NewTaskView: View {
    @State private var taskTitle = ""
    @State private var selectedTaskType = "Journal"
    @State private var selectedDate = Date()
    @State private var selectedTime = Date()
    @State private var taskDescription = ""

    let taskTypes = [
        "Journal", "Essay", "Presentation", "Practical Report", "Thesis",
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    TaskTitleSection(taskTitle: $taskTitle)

                    TaskTypeSection(
                        taskTypes: taskTypes,
                        selectedTaskType: $selectedTaskType
                    )

                    DeadlineSection(
                        selectedDate: $selectedDate,
                        selectedTime: $selectedTime
                    )

                    TaskDescriptionSection(taskDescription: $taskDescription)

                    Spacer(minLength: 100)
                }
                .padding(.horizontal, 20)
                .padding(.top, 25)
            }
            .navigationTitle("New Task")
            .navigationBarTitleDisplayMode(.inline)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        // Handle back action
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.blue)
                            .font(.title2)
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(action: {
                    print("Generate task with:")
                    print("Title: \(taskTitle)")
                    print("Type: \(selectedTaskType)")
                    print("Date: \(selectedDate)")
                    print("Time: \(selectedTime)")
                    print("Description: \(taskDescription)")
                }) {
                    Text("Generate")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.blue)
                        )
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 10)
                .background(Color(UIColor.systemBackground))
            }
        }
    }
}

struct NewTaskView_Previews: PreviewProvider {
    static var previews: some View {
        NewTaskView()
    }
}
