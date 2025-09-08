//
//  HomeView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

//
//  HomeView.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 15/09/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 20) {
                HeaderView()
                TodaySubtaskView()
                MyTaskView()
                Spacer(minLength: 100)  // ruang biar tab bar gak nutup konten
            }

            // Bottom tab + floating button
            HStack {
                CustomTabBar()
                    .frame(maxWidth: .infinity)  // biar tab bar tetap melebar penuh

                Spacer(minLength: 10)  // kasih ruang biar gak nabrak

                Button(action: {
                    print("Tambah task tapped")
                }) {
                    Image(systemName: "square.and.pencil")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.orange)
                        .clipShape(Circle())
                        .shadow(
                            color: .orange.opacity(0.4),
                            radius: 6,
                            x: 0,
                            y: 4
                        )
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 20)

        }
    }
}

#Preview {
    HomeView()
}
