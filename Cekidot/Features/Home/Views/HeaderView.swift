//
//  HeaderView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            Circle()
                .stroke(Color.purple.opacity(0.3), lineWidth: 3)
                .frame(width: 60, height: 60)
            
            VStack(alignment: .leading) {
                Text("Hi, Ica")
                    .font(.title3).bold()
                Text("Lets Finish your task today !")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
        }
        .padding(.horizontal)
    }
}
