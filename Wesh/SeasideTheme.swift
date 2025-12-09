//
//  SeasideTheme.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

enum SeasideTheme {  //enum works like a folder here
    // Text and shadow
    static let inkPrimary = Color.black.opacity(0.88)
    static let inkSecondary = Color.black.opacity(0.55)
    static let shadow = Color.black

    // Accent
    static let accent = Color(red: 0.20, green: 0.44, blue: 0.88)

    // Buttons and progress
    static let buttonGradient = LinearGradient(colors: [
        Color(red: 0.24, green: 0.58, blue: 0.98),
        Color(red: 0.14, green: 0.50, blue: 0.86)
    ], startPoint: .leading, endPoint: .trailing)

    static let progressGradient = LinearGradient(colors: [
        Color(red: 0.28, green: 0.60, blue: 0.96),
        Color(red: 0.56, green: 0.86, blue: 0.96)
    ], startPoint: .leading, endPoint: .trailing)

    static let track = Color.black.opacity(0.08)
}
