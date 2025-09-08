//
//  PreferenceView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 11/09/25.
//

import SwiftUI

struct PreferenceView: View {
    @Binding var preference: UserPreference
    @State private var showTimePicker = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Preference used to \n help user Breakdown the task")
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.top, 40)
            
            Text("Preference can changed on setting")
                .font(.subheadline)
                .foregroundColor(.gray)
            
            // User Name
            Text("Your Name")
                .padding(.horizontal)
                
            TextField("Your Answer", text: $preference.userName)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            // Major
            Text("What is your current major?")
                .padding(.horizontal)
            
            TextField("Your Answer", text: $preference.major)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            // Weekend toggle
            Toggle("Weekend didn’t do the task", isOn: $preference.weekendOff)
                .padding(.horizontal)
            
            // Work Time toggle
            Toggle("Using Work Time", isOn: $preference.useWorkTime)
                .padding(.horizontal)
            
            if preference.useWorkTime {
                HStack {
                    DatePicker("Start", selection: $preference.startTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                    
                    Text("to")
                    
                    DatePicker("End", selection: $preference.endTime, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                .padding(.horizontal)
            }
            
            Spacer()
            
            Button(action: {
                // TODO: save to UserDefaults / Core Data
                print("Saved: \(preference)")
            }) {
                Text("Save")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                    .foregroundColor(.black)
                    .cornerRadius(12)
                    .shadow(radius: 3)
            }
            .padding(.horizontal)
            .padding(.bottom, 30)
        }
        .background(Color("PrimaryColor").ignoresSafeArea())
    }
}
