//
//  SeasideBackgroundView.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

struct SeasideBackgroundView: View {
    var body: some View {
        Color.clear
            .background(
                ZStack {
                    LinearGradient(
                        colors: [
                            Color.white.opacity(0.98),
                            Color(red: 0.93, green: 0.97, blue: 1.0)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )

                    Image("main")
                        .resizable()
                        .scaledToFill()
                        .opacity(0.60)
                        .blendMode(.screen)

                    //depth
                    Image("main")
                        .resizable()
                        .scaledToFill()
                        .opacity(0.30)
                        .blur(radius: 1.2)
                        .offset(y: 50)

                    LinearGradient(
                        colors: [
                            .clear,
                            Color.black.opacity(0.06)
                        ],
                        startPoint: .center,
                        endPoint: .bottom
                    )
                }
                .ignoresSafeArea()
                .allowsHitTesting(false) //to avoid blocking touches 
            )
    }
}

