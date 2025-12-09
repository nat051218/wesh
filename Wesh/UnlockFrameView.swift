//
//  UnlockFrameView.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI
import SwiftDate

struct UnlockFrameView: View {
    @EnvironmentObject var store: BottleStore
    @Environment(\.dismiss) var dismiss
    @State private var animate = false
    
    var body: some View {
        ZStack {
            SeasideBackgroundView().ignoresSafeArea()
            if let _ = store.bottle {
                VStack (spacing: 18) {
                    Text("Frame Unlocked!")
                        .font(.system(.title, design: .rounded).weight(.bold))
                        .foregroundColor(SeasideTheme.accent)
                        .shadow(color: .white.opacity(0.7), radius: 4)
                   
                    ZStack {
                        // Soft glow
                        Circle()
                            .fill(.white.opacity(0.25))
                            .blur(radius: 45)
                            .scaleEffect(animate ? 1.2 : 0.6)
                            .animation(.easeOut(duration: 1.0), value: animate)
                        
                        LottieView(name: "Unlock")
                            .frame(width: 180, height: 180)
                            .opacity(animate ? 1 : 0)
                            .padding(.bottom, 6)
                            .animation(.easeOut(duration: 0.5), value: animate)
                    }

                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 22)
                            .fill(
                                LinearGradient(colors: [
                                    .white.opacity(0.85),
                                    .white.opacity(0.65)
                                ], startPoint: .top, endPoint: .bottom)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 22)
                                    .stroke(.white.opacity(0.4), lineWidth: 1.5)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 12, y: 8)
                        
                        if let binding = Binding($store.bottle) {
                            let bottleBinding = binding
                            FrameSnapshotView(bottle: bottleBinding)
                                .padding()
                        }
                    }
                    .scaleEffect(animate ? 1 : 0.6)
                    .rotationEffect(.degrees(animate ? 0 : -10))
                    .animation(.spring(response: 0.7, dampingFraction: 0.75), value: animate)
                    
                    Button("Close") { dismiss() }
                        .buttonStyle(.borderedProminent)
                        .tint(Color(red: 0.28, green: 0.60, blue: 0.96))
                        .padding(.top, 2)
                }
                .padding(.horizontal, 20)
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
                        animate = true
                        if let b = store.bottle {
                            store.totalFocusHours += b.currentHours
                        }
                    }
                }
            } else {
                Text("No photo frames currently.")
            }
        }
    }
}
