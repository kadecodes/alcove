//
//  NotchManager.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//

import AppKit

func getNotchInsetTop() -> CGFloat {
    return NSScreen.main?.safeAreaInsets.top ?? 0
}

func isCursorNearNotch(threshold: CGFloat = 20) -> Bool {
    guard let screen = NSScreen.main else { return false }
    let notchY = screen.frame.maxY - getNotchInsetTop()
    let mouseLocation = NSEvent.mouseLocation

    return abs(mouseLocation.y - notchY) < threshold
}
