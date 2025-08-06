//
//  DynamicIslandView.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//
// DynamicIslandView.swift
// Updated to be styled like a real floating Dynamic Island at the top center of screen

import AppKit
import SwiftUI

struct DynamicIslandView: View {
    // The state object that drives the UI
    @StateObject private var islandState = IslandState()

    var body: some View {
        // A container that mimics the notch's rounded corners
        ZStack {
            // Main horizontal container for the two "islands"
            HStack(spacing: 0) {
                if islandState.currentActivity != .none {
                    // LEFT ISLAND: Icon
                    leadingView()
                        .frame(minWidth: 50) // Ensure it has some width

                    // The gap in the middle that represents the camera housing
                    Spacer()
                        .frame(width: 80)

                    // RIGHT ISLAND: Status/Text
                    trailingView()
                        .frame(minWidth: 50)
                }
            }
            .padding(.horizontal, 12)
        }
        .background(Color.black)
        .clipShape(Capsule()) // Use Capsule shape for perfect rounded ends
        .animation(.spring(response: 0.5, dampingFraction: 0.7, blendDuration: 0.5), value: islandState.currentActivity)
        .transition(.scale.combined(with: .opacity))
        .frame(minHeight: 38) // Set height to match the menu bar
    }

    // Builds the view for the left side (the icon)
    @ViewBuilder
    private func leadingView() -> some View {
        switch islandState.currentActivity {
        case .volume:
            Image(systemName: "speaker.wave.2.fill")
        case .brightness:
            Image(systemName: "sun.max.fill")
        case .dnd(let isOn) where isOn:
            Image(systemName: "moon.fill")
            // ... inside the leadingView() function
            case .device(_, _): // <-- CHANGE IS HERE
                // Example for AirPods
                Image(systemName: "airpodspro")
                    .font(.title3)
            // ...
        default:
            EmptyView()
        }
    }

    // Builds the view for the right side (the status bar or text)
    @ViewBuilder
    private func trailingView() -> some View {
        switch islandState.currentActivity {
        case .volume(let level), .brightness(let level):
            ProgressView(value: Double(level))
                .progressViewStyle(.linear)
                .frame(width: 100)
        case .dnd(let isOn):
            Text(isOn ? "On" : "Off")
                .font(.caption)
        case .device(_, let battery):
            // Circular battery indicator like on iOS
            ZStack {
                Circle().stroke(Color.gray.opacity(0.5), lineWidth: 3)
                Circle()
                    .trim(from: 0, to: CGFloat(battery))
                    .stroke(Color.green, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                Text("\(Int(battery * 100))")
                    .font(.caption)
                    .fontWeight(.bold)
            }
            .frame(width: 28, height: 28)
        default:
            EmptyView()
        }
    }
}
