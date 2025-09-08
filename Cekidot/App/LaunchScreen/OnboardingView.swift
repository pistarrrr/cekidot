//
//  FirstLaunchScreen.swift
//  Cekidot
//
//  Created by Vistar Tiop R on 10/09/25.
//
//
//import SwiftUI
//
//struct OnboardingPage: Identifiable {
//    let id = UUID()
//    let title: String
//    let description: String
//    let color: Color
//}
//
//struct OnboardingView: View {
//    let pages: [OnboardingPage] = [
//        OnboardingPage(
//            title: "AI-Powered Task Breakdown",
//            description: "To allow users to create a task and have it automatically broken down into smaller steps using AI",
//            color: Color("PrimaryColor")
//        ),
//        OnboardingPage(
//            title: "Calendar Integration",
//            description: "To integrate the user’s tasks with their personal calendar, making task deadlines more manageable and visually trackable",
//            color: Color("SecondaryColor")
//        ),
//        OnboardingPage(
//            title: "EXP System + Reward",
//            description: "To track the user’s progress via an EXP system, And offer rewards for completing tasks.",
//            color: Color("TersierColor")
//        )
//    ]
//
//    @State private var selection = 0
//
//    var body: some View {
//        ZStack {
//            // Background color with smooth transition
//            pages[selection].color
//                .ignoresSafeArea()
//                .animation(.easeInOut(duration: 0.5), value: selection)
//
//            VStack {
//                TabView(selection: $selection) {
//                    ForEach(0..<pages.count, id: \.self) { index in
//                        VStack {
//                            Spacer()
//
//                            Text(pages[index].title)
//                                .font(.headline)
//                                .bold()
//                                .foregroundColor(.black)
//                                .padding(.bottom, 10)
//
//                            Text(pages[index].description)
//                                .font(.subheadline)
//                                .multilineTextAlignment(.center)
//                                .padding(.horizontal, 40)
//                                .foregroundColor(.black)
//
//                            Spacer()
//                        }
//                        .tag(index)
//                    }
//                }
//                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
//
//                // Custom Capsule Pagination
//                HStack(spacing: 8) {
//                    ForEach(0..<pages.count, id: \.self) { index in
//                        Capsule()
//                            .fill(index == selection ? Color.white : Color.gray.opacity(0.5))
//                            .frame(width: index == selection ? 30 : 10, height: 10)
//                            .animation(.easeInOut(duration: 0.3), value: selection)
//                    }
//                }
//                .padding(.bottom, 30)
//            }
//        }
//    }
//}
//
//
//struct OnboardingView_Previews: PreviewProvider {
//    static var previews: some View {
//        OnboardingView()
//    }
//}

//import SwiftUI
//
//struct OnboardingPage: Identifiable {
//    let id = UUID()
//    let title: String
//    let description: String
//    let color: Color
//}
//
//struct OnboardingView: View {
//    let pages: [OnboardingPage] = [
//        OnboardingPage(
//            title: "AI-Powered Task Breakdown",
//            description: "To allow users to create a task and have it automatically broken down into smaller steps using AI",
//            color: Color.blue.opacity(0.7)
//        ),
//        OnboardingPage(
//            title: "Calendar Integration",
//            description: "To integrate the user’s tasks with their personal calendar, making task deadlines more manageable and visually trackable",
//            color: Color.green.opacity(0.7)
//        ),
//        OnboardingPage(
//            title: "EXP System + Reward",
//            description: "To track the user’s progress via an EXP system, And offer rewards for completing tasks.",
//            color: Color.orange.opacity(0.8)
//        )
//    ]
//
//    @State private var selection = 0
//
//    var body: some View {
//        ZStack {
//            // Background with smooth transition
//            pages[selection].color
//                .ignoresSafeArea()
//                .animation(.easeInOut(duration: 0.5), value: selection)
//
//            VStack {
//                TabView(selection: $selection) {
//                    ForEach(0..<pages.count, id: \.self) { index in
//                        VStack {
//                            Spacer()
//
//                            VStack {
//                                Text(pages[index].title)
//                                    .font(.headline)
//                                    .bold()
//                                    .foregroundColor(.black)
//                                    .padding(.bottom, 10)
//
//                                Text(pages[index].description)
//                                    .font(.subheadline)
//                                    .multilineTextAlignment(.center)
//                                    .padding(.horizontal, 40)
//                                    .foregroundColor(.black)
//                            }
//                            // fade + slide animation
//                            .transition(.asymmetric(
//                                insertion: .move(edge: .trailing).combined(with: .opacity),
//                                removal: .move(edge: .leading).combined(with: .opacity)
//                            ))
//                            .animation(.easeInOut(duration: 0.5), value: selection)
//
//                            Spacer()
//                        }
//                        .tag(index)
//                    }
//                }
//                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
//
//                // Capsule Pagination
//                HStack(spacing: 8) {
//                    ForEach(0..<pages.count, id: \.self) { index in
//                        Capsule()
//                            .fill(index == selection ? Color.white : Color.gray.opacity(0.5))
//                            .frame(width: index == selection ? 30 : 10, height: 10)
//                            .animation(.easeInOut(duration: 0.3), value: selection)
//                    }
//                }
//                .padding(.bottom, 30)
//            }
//        }
//    }
//}
//
//struct OnboardingView_Previews: PreviewProvider {
//    static var previews: some View {
//        OnboardingView()
//    }
//}

import SwiftUI

struct OnboardingPage {
    let title: String
    let description: String
    let color: Color
}

struct OnboardingView: View {
    let pages: [OnboardingPage] = [
        OnboardingPage(
            title: "AI Breakdown",
            description: "App helps you breakdown tasks automatically",
            color: .blue
        ),
        OnboardingPage(
            title: "Calendar Sync",
            description: "Easily sync tasks with your calendar",
            color: .yellow
        ),
        OnboardingPage(
            title: "Gamification",
            description: "Earn XP and rewards for completing tasks",
            color: .orange
        ),
    ]

    @State private var selection = 0
    var onFinished: (() -> Void)? = nil

    var body: some View {
        ZStack {
            pages[selection].color
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: selection)

            VStack {
                TabView(selection: $selection) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        VStack {
                            Spacer()
                            Text(pages[index].title)
                                .font(.headline).bold()
                                .padding(.bottom, 10)
                            Text(pages[index].description)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                            Spacer()
                        }
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))

                // Capsule Pagination + Next button
                HStack {
                    HStack(spacing: 8) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            Capsule()
                                .fill(
                                    index == selection
                                        ? Color.gray : Color.gray.opacity(0.5)
                                )
                                .frame(
                                    width: index == selection ? 30 : 10,
                                    height: 10
                                )
                        }
                    }

                    Spacer()

                    Button(action: {
                        if selection < pages.count - 1 {
                            selection += 1
                        } else {
                            onFinished?()
                        }
                    }) {
                        Text(selection == pages.count - 1 ? "Continue" : "Next")
                            .foregroundColor(.black)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 10)
                            .background(Color.white)
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 30)
            }
        }
    }
}

struct OnboardingView_Previews: PreviewProvider {
    static var previews: some View {
        OnboardingView()
    }
}
