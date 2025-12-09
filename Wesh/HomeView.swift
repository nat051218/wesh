//
//  HomeView.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: BottleStore
    @State private var showCreate = false
    @State private var showRecord = false
    @State private var showUnlock = false
    @State private var showShare = false
    @State private var showImport = false
    @State private var importText = ""

    
    private let maxContentWidth: CGFloat = 680
    private let horizontalPadding: CGFloat = 20
    
    var body: some View {
        ZStack {
            SeasideBackgroundView()
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    header
                    
                    if let bottle = store.bottle { //if there is a bottle, show bottle section
                        bottleSection(bottle)
                    } else {
                        emptySection //empty intro section if no bottle has been created
                    }
                    footerNote
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, horizontalPadding)
                .padding(.bottom, 36)
                .frame(maxWidth: maxContentWidth)
            }
            .ignoresSafeArea(.keyboard, edges: .bottom)
            .scrollIndicators(.hidden)
            .scrollBounceBehavior(.basedOnSize) //bounces when reaches the end of the content
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        }
        .sheet(isPresented: $showRecord) {
            FocusRecordView()
                .environmentObject(store)
                .presentationDetents([.medium, .large])
                .presentationCornerRadius(24)
                .presentationDragIndicator(.visible)
                .presentationBackground(.thinMaterial)
        }
        .sheet(isPresented: $showShare) {
            ShareSheet(activityItems: [store.exportProgressString()])
            }
        
        .sheet(isPresented: $showImport) {
            VStack(spacing: 20) {
                Text("Paste Progress Code")
                    .font(.headline)
                TextField("WESH-xxxx|A:..", text: $importText)
                    .textFieldStyle(.roundedBorder)
                    .padding()

                Button("Import") {
                    store.importProgress(from: importText)
                    showImport = false
                }
                .buttonStyle(.borderedProminent)

                Button("Cancel") { showImport = false }
                    .padding(.top, 4)
            }
            .padding()
        }


        .fullScreenCover(isPresented: $showUnlock) {
            PhotoFrameView()
                .environmentObject(store)
        }
        .fullScreenCover(isPresented: $showCreate) {
            CreateBottleView()
                  .environmentObject(store)
        }
    }
}


private extension HomeView {
    var header: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Wesh")
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    .foregroundStyle(SeasideTheme.inkPrimary)
                
                Text("We wish...🌟")
                    .font(.callout)
                    .foregroundStyle(SeasideTheme.inkSecondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.9)
            }
            
            Spacer(minLength: 16)
            }
            .padding(.horizontal, horizontalPadding)
            .padding(.top, 6)
            .safeAreaPadding(.top, 10)
        }
    
    @ViewBuilder //combines multiple views into one result
    func bottleSection(_ bottle: Bottle) -> some View {
        let remaining = max(0, bottle.totalHours - bottle.currentHours)
        let unlocked = bottle.isUnlocked
        let progress = min(1.0, Double(bottle.currentHours) / Double(max(1, bottle.totalHours)))
        
        VStack(spacing: 18) {
            Card {
                HStack(spacing: 16) {
                    ProgressRing(progress: progress, lineWidth: 12)
                        .frame(width: 96, height: 96)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text(unlocked ? "Goal Completed" : "Focus Progress")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(SeasideTheme.inkSecondary)
                            .textCase(.uppercase)
                            .tracking(0.6)
                        
                        Text("\(unlocked ? "🙌🏻" : "🎯") \(bottle.goal)")
                            .font(.system(.title2, design: .rounded).weight(.semibold))
                            .foregroundStyle(SeasideTheme.inkPrimary)
                            .lineLimit(2)
                            .minimumScaleFactor(0.9)
                        
                        HStack(spacing: 8) {
                            Label(unlocked ? "Unlocked" : "\(remaining) hrs left",
                                  systemImage: unlocked ? "sparkles" : "hourglass")
                                .font(.footnote.weight(.semibold))
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(.ultraThinMaterial, in: Capsule())
                                .foregroundStyle(SeasideTheme.accent)
                            Spacer()
                        }
                        .padding(.top, 2)
                    }
                    Spacer()
                }
            }
            
            HStack(spacing: 14) {
                Button {
                    showRecord = true
                } label: {
                    Label("Add", systemImage: "checkmark.circle.fill")
                        .symbolRenderingMode(.hierarchical) //gradient
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)

                }
                .buttonStyle(PrimaryCuteButtonStyle())
                
                Button {
                    showUnlock = true
                } label: {
                    Label("Frame", systemImage: "photo.on.rectangle.angled")
                        .symbolRenderingMode(.hierarchical)
                        .frame(maxWidth: .infinity)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .frame(height: 50)
                }
                .buttonStyle(SecondaryCuteButtonStyle())
                
                Button {
                    showCreate = true
                } label: {
                    Label("Set", systemImage: "slider.horizontal.3")
                        .symbolRenderingMode(.hierarchical)
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)

                }
                .buttonStyle(SecondaryCuteButtonStyle())
            }
            VStack (spacing: 16) {
                HStack(spacing: 14) {
                    Button {
                        showShare = true
                    } label: {
                        Label("Share", systemImage: "square.and.arrow.up")
                            .symbolRenderingMode(.hierarchical)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                    }
                    .buttonStyle(SecondaryCuteButtonStyle())

                    Button {
                        showImport = true
                    } label: {
                        Label("Import", systemImage: "arrow.down.doc")
                            .symbolRenderingMode(.hierarchical)
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                    }
                    .buttonStyle(SecondaryCuteButtonStyle())
                }
            }
           
            
            Card {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Progress")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(SeasideTheme.inkSecondary)
                            .textCase(.uppercase)
                        Spacer()
                        Text("\(bottle.currentHours) / \(bottle.totalHours) hrs")
                            .font(.footnote.weight(.semibold))
                            .foregroundStyle(SeasideTheme.inkPrimary)
                    }
                    
                    CuteProgressView(current: bottle.currentHours, total: bottle.totalHours)
                        .frame(height: 12)
                        .clipShape(Capsule())
                        .overlay(
                            Capsule().strokeBorder(Color.white.opacity(0.25), lineWidth: 0.6)
                        )
                        .padding(.top, 2)
                    
                    Divider().opacity(0.18)
                    
                    HStack(spacing: 10) {
                        Text("🫂").font(.title3)
                        Text("\(bottle.userA) • \(bottle.userB)")
                            .font(.callout.weight(.medium))
                            .foregroundStyle(SeasideTheme.inkPrimary)
                        Spacer()
                    }
                    
                    HStack(spacing: 10) {
                        Text("🗓️").font(.title3)
                        Text("Started \(bottle.startDate.formatted(date: .abbreviated, time: .omitted))")
                            .font(.callout)
                            .foregroundStyle(SeasideTheme.inkSecondary)
                        Spacer()
                    }
                    
                    if !bottle.reward.isEmpty {
                        HStack(spacing: 10) {
                            Text("🎁").font(.title3)
                            Text("\(bottle.reward)")
                                .font(.callout)
                                .foregroundStyle(SeasideTheme.inkSecondary)
                            Spacer()
                        }
                    }
                }
            }
        }
    }
    
    // Empty intro
    var emptySection: some View {
        VStack(spacing: 18) {
            Card {
                VStack(spacing: 16) {
                    HStack(spacing: 12) {
                        Circle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 38, height: 38)
                            .overlay {
                                Image(systemName: "water.waves")
                                    .foregroundStyle(SeasideTheme.accent)
                            }
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Welcome to Wesh")
                                .font(.system(.title3, design: .rounded).weight(.semibold))
                                .foregroundStyle(SeasideTheme.inkPrimary)
                            Text("Study together, unlock memories.")
                                .font(.footnote)
                                .foregroundStyle(SeasideTheme.inkSecondary)
                        }
                        Spacer()
                    }
                    
                    Text("Focus side by side, track your progress, and celebrate the little wins together!")
                        .font(.callout)
                        .foregroundStyle(SeasideTheme.inkSecondary)
                        .multilineTextAlignment(.leading)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    Button {
                        showCreate = true
                    } label: {
                        Label("Get Started", systemImage: "sparkles")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PrimaryCuteButtonStyle())
                }
            }
        }
    }
    
    var footerNote: some View {
        Text("made with care • tpe, tw")
            .font(.footnote)
            .foregroundStyle(SeasideTheme.inkSecondary.opacity(0.8))
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(.top, 6)
            .padding(.bottom, 4)
    }
}




#Preview {
    HomeView()
        .environmentObject(BottleStore())
}
