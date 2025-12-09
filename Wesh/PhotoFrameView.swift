//
//  PhotoFrameView.swift
//  Wesh
//
//  Created by natalee chen on 03/12/2025.
//

import SwiftUI

struct PhotoFrameView: View {
    @EnvironmentObject var store: BottleStore
    @Environment(\.dismiss) var dismiss
    @State private var shareSnapshot = false
    @State private var exportedImage: UIImage?

    var body: some View {
        NavigationStack {
            ZStack {
                SeasideBackgroundView()

                VStack(spacing: 22) {
                    if let bottle = store.bottle {

                        Card {
                            VStack(spacing: 14) {

                                Text("📸 Our Moment")
                                    .font(.title3.weight(.semibold))
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                // Polaroid Frame
                                ZStack {
                                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                                        .fill(Color.white)
                                        .shadow(color: .black.opacity(0.12),
                                                radius: 18, y: 10)
                                        .frame(width: 340, height: 460)

                                    if let bottleBinding = Binding($store.bottle) { //if the bottle exists,give it a Binding so it can be shown
                                        //Unlocked
                                        if bottleBinding.wrappedValue.isUnlocked {
                                            
                                            FrameSnapshotView(bottle: bottleBinding) //show selected photo
                                                .frame(width: 310, height: 420)
                                                .padding(.top, 6)
                                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                        } else {
                                            //Locked
                                            VStack(spacing: 12) {
                                                RoundedRectangle(cornerRadius: 16)
                                                    .fill(
                                                        LinearGradient(colors: [
                                                            Color(red: 0.88, green: 0.94, blue: 1.0),
                                                            Color(red: 0.92, green: 0.98, blue: 1.0)
                                                        ], startPoint: .top, endPoint: .bottom)
                                                    )
                                                    .aspectRatio(3/2, contentMode: .fit)
                                                    .overlay {
                                                        Image(systemName: "lock.fill")
                                                            .font(.system(size: 42, weight: .bold))
                                                            .foregroundStyle(.gray.opacity(0.45))
                                                    }

                                                Text("Unlock by reaching towards your goal🗝️")
                                                    .font(.headline)
                                                    .multilineTextAlignment(.center)
                                                    .padding(.horizontal)

                                                Text("\(bottleBinding.wrappedValue.userA) • \(bottleBinding.wrappedValue.userB)")
                                                    .font(.subheadline.weight(.medium))
                                                    .foregroundStyle(.secondary)
                                            }
                                            .padding(.horizontal)
                                        }
                                    }
                                }

                                if bottle.isUnlocked {
                                    Label("Unlocked🔓 — congrats!", systemImage: "sparkles")
                                        .font(.footnote.weight(.semibold))
                                        .foregroundStyle(SeasideTheme.accent)
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 6)
                                        .background(.ultraThinMaterial, in: Capsule())
                                }

                                // Share / Save button
                                if bottle.isUnlocked {
                                    Button {
                                        exportSnapshot(bottle: bottle)
                                    } label: {
                                        Label("Share / Save", systemImage: "square.and.arrow.up")
                                            .frame(maxWidth: .infinity)
                                    }
                                    .buttonStyle(SecondaryCuteButtonStyle())
                                    .padding(.top, 4)
                                }
                            }
                        }

                    } else {
                        Text("No bottle found.")
                            .foregroundStyle(.secondary)
                    }

                    Spacer()
                }
                .padding(.top, 8)
            }
            //X mark
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.headline.weight(.semibold))
                            .padding(8)
                            .background(.ultraThinMaterial, in: Circle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
        }

        //Share sheet
        .sheet(isPresented: $shareSnapshot) {
            if let img = exportedImage {
                ShareSheet(activityItems: [img])
            }
        }
    }

    private func exportSnapshot(bottle: Bottle) {
        let renderer = ImageRenderer( //ImageRenderer = turns SwiftUI view into a UI Image
            content: FrameSnapshotView(bottle: .constant(bottle))
                .frame(width: 1080, height: 1350) // clean export size
        )

        renderer.scale = UIScreen.main.scale //to ensure high resolution export

        if let uiImage = renderer.uiImage {
            exportedImage = uiImage
            shareSnapshot = true
        }
    }
}

