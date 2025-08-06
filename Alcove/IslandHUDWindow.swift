//
//  IslandHUDWindow.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//
import AppKit
import SwiftUI
import CoreGraphics

class IslandHUDWindow {
    private var window: NSWindow!

    init?() {
        print("Attempting to initialize IslandHUDWindow...") // <-- ADD THIS

        guard let screen = NSScreen.main,
              let displayID = screen.deviceDescription[NSDeviceDescriptionKey("NSScreenNumber")] as? CGDirectDisplayID,
              CGDisplayIsBuiltin(displayID) != 0 else {
            
            // This will now tell you if the check failed
            print("Initialization failed: Not a built-in display or could not get display ID.") // <-- ADD THIS
            return nil
        }
        
        print("Display check successful. Creating window...") // <-- ADD THIS
        
        // --- The rest of the code is unchanged ---
        let notchWidth: CGFloat = 280
        let notchHeight: CGFloat = 38

        let x = screen.frame.midX - (notchWidth / 2)
        let y = screen.frame.maxY - notchHeight - 2

        window = NSWindow(
            contentRect: NSRect(x: x, y: y, width: notchWidth, height: notchHeight),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )

        window.isOpaque = false
        window.backgroundColor = .clear
        window.level = .statusBar
        window.ignoresMouseEvents = true
        window.collectionBehavior = [.canJoinAllSpaces, .stationary, .fullScreenAuxiliary]
        window.title = "Alcove"
        window.contentView = NSHostingView(rootView: DynamicIslandView())
        window.makeKeyAndOrderFront(nil)
        
        print("Window created and ordered front.") // <-- ADD THIS
    }
}
