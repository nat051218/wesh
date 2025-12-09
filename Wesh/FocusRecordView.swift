//
//  FocusRecordView.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//
import SwiftUI

struct FocusRecordView: View {
    @EnvironmentObject var store: BottleStore
    @Environment(\.dismiss) var dismiss
    @State private var hoursA = 0
    @State private var hoursB = 0
    @State private var showUnlockView = false

    
    var body: some View {
        NavigationStack {
            ZStack {
                SeasideBackgroundView()
                Form {
                    if let b = store.bottle {
                        Section("Today’s Focus") {
                            Stepper("🪸 \(b.userA): \(hoursA) hrs", value: $hoursA, in: 0...24)
                            Stepper("🐚 \(b.userB): \(hoursB) hrs", value: $hoursB, in: 0...24)
                        }
                        Section {
                            Button {
                                let total = hoursA + hoursB
                                store.addHours(total)
                                if store.bottle?.isUnlocked == true {
                                    showUnlockView = true
                                } else {
                                    dismiss()
                                }
                            } label: {
                                Label("Update Progress", systemImage: "checkmark.circle.fill")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(PrimaryCuteButtonStyle())
                        }
                    } else {
                        Section { Text("Create a bottle first to start your focus journey!").foregroundStyle(.secondary) }
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Today’s Focus")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showUnlockView) {
                          UnlockFrameView()
            }
        }
    }
}
