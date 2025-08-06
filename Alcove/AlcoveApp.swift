//
//  AlcoveApp.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//
import SwiftUI
import AppKit
import MediaPlayer

@main
struct AlcoveApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate

    var body: some Scene {
        // We hide the main window because our UI is in the notch and menu bar
        WindowGroup {
            ContentView()
                .frame(width: 0, height: 0)
                .hidden()
        }
    }
}

// MARK: - App Delegate

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBarController: StatusBarController?
    var islandHUD: IslandHUDWindow?

    // ... inside your AppDelegate class
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Initialize the HUD that appears under the notch
        islandHUD = IslandHUDWindow()

        // NEW: Check if the initialization was successful
        if islandHUD == nil {
            print("AppDelegate: islandHUD could not be created.")
        } else {
            print("AppDelegate: islandHUD created successfully.")
        }

        // Initialize the menu bar icon controller
        statusBarController = StatusBarController()

        // Set up media commands
        setupRemoteMediaCommands()
    }

    func setupRemoteMediaCommands() {
        let commandCenter = MPRemoteCommandCenter.shared()

        commandCenter.playCommand.addTarget { _ in
            self.runAppleScript("tell application \"Music\" to play")
            return .success
        }

        commandCenter.pauseCommand.addTarget { _ in
            self.runAppleScript("tell application \"Music\" to pause")
            return .success
        }

        commandCenter.nextTrackCommand.addTarget { _ in
            self.runAppleScript("tell application \"Music\" to next track")
            return .success
        }

        commandCenter.previousTrackCommand.addTarget { _ in
            self.runAppleScript("tell application \"Music\" to previous track")
            return .success
        }
    }

    func runAppleScript(_ script: String) {
        if let appleScript = NSAppleScript(source: script) {
            var error: NSDictionary?
            appleScript.executeAndReturnError(&error)
            if let error = error {
                print("AppleScript Error: \(error)")
            }
        }
    }
}
