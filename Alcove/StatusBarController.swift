//
//  StatusBarController.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//

// StatusBarController.swift
// Handles the menu bar icon and positions the dynamic island centered under the MacBook notch

import Cocoa
import SwiftUI

class StatusBarController {
    private var statusItem: NSStatusItem!
    private var popover: NSPopover!

    init() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        popover = NSPopover()

        if let button = statusItem.button {
            button.image = NSImage(systemSymbolName: "circle.fill", accessibilityDescription: "Alcove")
            button.target = self
            button.action = #selector(togglePopover(_:))
        }

        popover.contentViewController = NSHostingController(rootView: DynamicIslandView())
        popover.behavior = .transient
        popover.contentSize = NSSize(width: 180, height: 60)
    }

    @objc func togglePopover(_ sender: Any?) {
        guard let button = statusItem.button,
              let screen = NSScreen.main else { return }

        if popover.isShown {
            popover.performClose(sender)
            return
        }

        // Calculate center of screen and offset island under notch
        let popoverWidth: CGFloat = popover.contentSize.width
        let screenWidth = screen.frame.width
        let notchCenterX = screenWidth / 2
        let buttonFrame = button.window?.frame ?? .zero
        let buttonX = buttonFrame.origin.x
        let offsetX = notchCenterX - (popoverWidth / 2) - buttonX

        let adjustedBounds = button.bounds.offsetBy(dx: offsetX, dy: 0)

        popover.show(relativeTo: adjustedBounds, of: button, preferredEdge: .minY)
    }
}

