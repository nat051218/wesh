//
//  Card.swift
//  Wesh
//
//  Created by natalee chen on 06/12/2025

import SwiftUI

struct Card<Content: View>: View {
    private let content: Content

    init(@ViewBuilder content: () -> Content) { //takes any content and put it inside a card
        self.content = content()
    }

    var body: some View {
        ZStack {
            let shape = RoundedRectangle(cornerRadius: 20, style: .continuous)

            shape
                .fill(Color.white.opacity(0.5))
                .overlay(shape.fill(.ultraThinMaterial))
                .overlay(shape.strokeBorder(Color.white.opacity(0.28), lineWidth: 0.8))
                .shadow(color: SeasideTheme.shadow.opacity(0.10), radius: 14, y: 8)

            content
                .padding(20)
        }
        .padding(.horizontal, 16)
        .frame(maxWidth: 720)
    }
}
