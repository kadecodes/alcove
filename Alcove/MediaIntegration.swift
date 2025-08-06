//
//  MediaIntegration.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//

import MediaPlayer
import AppKit

func getNowPlayingArtwork() -> NSImage? {
    guard let info = MPNowPlayingInfoCenter.default().nowPlayingInfo,
          let artwork = info[MPMediaItemPropertyArtwork] as? MPMediaItemArtwork else {
        return nil
    }

    let size = NSSize(width: 60, height: 60)

    guard let cgImage = artwork.image(at: size)?.cgImage(forProposedRect: nil, context: nil, hints: nil) else {
        return nil
    }

    return NSImage(cgImage: cgImage, size: size)
}

func getNowPlayingTitle() -> String {
    guard let info = MPNowPlayingInfoCenter.default().nowPlayingInfo,
          let title = info[MPMediaItemPropertyTitle] as? String else {
        return "Not Playing"
    }
    return title
}

func getNowPlayingArtist() -> String {
    guard let info = MPNowPlayingInfoCenter.default().nowPlayingInfo,
          let artist = info[MPMediaItemPropertyArtist] as? String else {
        return ""
    }
    return artist
}
