//
//  CuteProgressView.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

//Progress Bar
struct CuteProgressView: View {
    var current: Int
    var total: Int

    private var progress: Double {
        guard total > 0 else { return 0 } //prevents division by 0
        return min(1, max(0, Double(current) / Double(total))) //cap = 1
    }

    var body: some View {
        GeometryReader { proxy in //GeometryReader = lets the view measure its available space
            let width = proxy.size.width
            let height: CGFloat = 10

            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: height/2, style: .continuous)
                    .fill(SeasideTheme.track)
                    .frame(height: height)

                RoundedRectangle(cornerRadius: height/2, style: .continuous)
                    .fill(SeasideTheme.progressGradient)
                    .frame(width: width * progress, height: height)
            }
        }
        .frame(height: 10)
        .animation(.spring(duration: 0.45, bounce: 0.2), value: current)
    }
}
