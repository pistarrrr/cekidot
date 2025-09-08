//
//  EmptyView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct EmptyStateView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "tray") // ikon kosong
                .font(.system(size: 48))
                .foregroundColor(.gray.opacity(0.6))
            
            Text("No task to view")
                .font(.headline)
                .foregroundColor(.black)
            
            Text("Please add task first")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}


#Preview {
    EmptyStateView()
}
