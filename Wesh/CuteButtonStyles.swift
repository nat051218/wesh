//
//  CuteButtonStyles.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

struct PrimaryCuteButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                SeasideTheme.buttonGradient
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1) //slightly shrinks when tapped
            .shadow(color: SeasideTheme.shadow.opacity(configuration.isPressed ? 0.08 : 0.16), radius: configuration.isPressed ? 6 : 10, y: 6)
            .animation(.spring(duration: 0.22, bounce: 0.1), value: configuration.isPressed)
    }
}

struct SecondaryCuteButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(SeasideTheme.accent)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .strokeBorder(SeasideTheme.accent.opacity(0.18), lineWidth: 0.8)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
            .shadow(color: SeasideTheme.shadow.opacity(configuration.isPressed ? 0.06 : 0.12), radius: configuration.isPressed ? 4 : 8, y: 4)
            .animation(.spring(response: 0.22, dampingFraction: 0.86), value: configuration.isPressed)
    }
}
