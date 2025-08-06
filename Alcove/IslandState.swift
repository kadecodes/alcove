//
//  IslandState.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/6/25.
//

import SwiftUI
import Combine

// Defines the different types of activities the island can display
enum IslandActivity: Equatable {
    case none
    case volume(level: Float)
    case brightness(level: Float)
    case dnd(isOn: Bool)
    // Placeholder for future device implementation
    case device(name: String, battery: Float)
}

// Manages the current state of the Dynamic Island
class IslandState: ObservableObject {
    @Published var currentActivity: IslandActivity = .none
    
    private var activityTimer: AnyCancellable?

    init() {
        // Start monitoring system changes
        setupSystemMonitoring()
    }
    
    private func setupSystemMonitoring() {
        // Monitor Volume, Brightness, and DND every second
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            // NOTE: In a real app, you'd use notification-based listeners
            // instead of polling, but this is simpler for demonstration.
            let newVolume = getSystemVolume()
            let newBrightness = getBrightness()
            let dndStatus = isDNDEnabled()

            // A simple logic to decide priority. A real app might need a more robust queue.
            if dndStatus != self?.isDndActive() {
                self?.showActivity(.dnd(isOn: dndStatus))
            } else if newBrightness != self?.currentBrightnessLevel() {
                 self?.showActivity(.brightness(level: newBrightness))
            } else if newVolume != self?.currentVolumeLevel() {
                self?.showActivity(.volume(level: newVolume))
            }
        }
    }
    
    // Shows an activity and sets a timer to hide it after a few seconds
    func showActivity(_ activity: IslandActivity) {
        // Avoid noisy updates for the same continuous change (like dragging a slider)
        guard activity != self.currentActivity else {
            // Reset the timer if the same activity is reported
            resetTimer()
            return
        }
        
        DispatchQueue.main.async {
            self.currentActivity = activity
            self.resetTimer()
        }
    }

    private func resetTimer() {
        // Invalidate any existing timer
        activityTimer?.cancel()
        // Set a new timer to hide the activity after 3 seconds
        activityTimer = Timer.publish(every: 3.0, on: .main, in: .common)
            .autoconnect()
            .sink { _ in
                self.currentActivity = .none
                self.activityTimer?.cancel()
            }
    }
    
    // Helper functions to get current state values without a full switch
    private func isDndActive() -> Bool {
        if case .dnd(let isOn) = currentActivity { return isOn }
        return isDNDEnabled()
    }
    
    private func currentVolumeLevel() -> Float {
        if case .volume(let level) = currentActivity { return level }
        return getSystemVolume()
    }
    
    private func currentBrightnessLevel() -> Float {
        if case .brightness(let level) = currentActivity { return level }
        return getBrightness()
    }
}
