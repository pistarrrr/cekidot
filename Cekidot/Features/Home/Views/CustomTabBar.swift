//
//  CustomTabBar.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 16/09/25.
//

import SwiftUI

struct CustomTabBar: View {
    @State private var selectedTab: Tab = .task
    
    enum Tab {
        case task, schedule, setting
    }
    
    var body: some View {
        HStack(spacing: 20) {
            tabItem(icon: "list.bullet.clipboard", title: "Task", tab: .task)
            tabItem(icon: "calendar", title: "Schedule", tab: .schedule)
            tabItem(icon: "gearshape", title: "Setting", tab: .setting)
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 30)
                .fill(Color.white)
                .shadow(color: .gray.opacity(0.3), radius: 8, x: 0, y: 4)
        )
    }
    
    private func tabItem(icon: String, title: String, tab: Tab) -> some View {
        Button {
            selectedTab = tab
        } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                Text(title)
                    .font(.caption)
            }
            .foregroundColor(selectedTab == tab ? .black : .gray)
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(
                selectedTab == tab ? Color.gray.opacity(0.3) : Color.clear
            )
            .clipShape(Capsule())
        }
    }
}
