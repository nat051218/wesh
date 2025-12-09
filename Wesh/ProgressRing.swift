//
//  ProgressRing.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

struct ProgressRing: View {
    let progress: Double   // 0...1
    var lineWidth: CGFloat = 10
    var showsPercent: Bool = true

    var body: some View {
        ZStack {
            Circle()
                .stroke(SeasideTheme.track, lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: CGFloat(max(0, min(1, progress)))) //the portion of the circle filled
                .stroke(SeasideTheme.progressGradient, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90)) //start from the top
                .animation(.spring(duration: 0.5, bounce: 0.2), value: progress)

            if showsPercent {
                Text(progress.formatted(.percent.precision(.fractionLength(0))))
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(SeasideTheme.inkPrimary)
            }
        }
    }
}
