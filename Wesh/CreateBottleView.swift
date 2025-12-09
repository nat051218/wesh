//
//  CreateBottleView.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//



import SwiftUI

struct CreateBottleView: View {
    @EnvironmentObject var store: BottleStore
    @Environment(\.dismiss) var dismiss
    
    @State private var goal = ""
    @State private var totalHours = 10
    @State private var reward = ""
    @State private var userA = ""
    @State private var userB = ""
    @State private var startDate = Date()
    @State private var showAlert = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                SeasideBackgroundView()
                    .ignoresSafeArea()

                ZStack(alignment: .bottom) {

                    Form {
                        Section {
                            TextField("Enter your shared goal…", text: $goal)
                                .textInputAutocapitalization(.sentences)
                        } header: { Text("🎯 Goal") }
                        
                        Section {
                            Stepper("\(totalHours) hrs",
                                    value: $totalHours,
                                    in: 1...500)
                        } header: { Text("⏱️ Set Focus Hours") }
                        
                        Section {
                            TextField("The reward afterwards…", text: $reward)
                                .textInputAutocapitalization(.sentences)
                        } header: { Text("🎁 Reward") }
                        
                        Section {
                            TextField("Your name", text: $userA)
                                .textInputAutocapitalization(.words)
                            
                            TextField("Partner’s name", text: $userB)
                                .textInputAutocapitalization(.words)
                        } header: { Text("🫂 Participants") }
                        
                        Section {
                            DatePicker("Start Date",
                                       selection: $startDate,
                                       displayedComponents: .date)
                        } header: { Text("📅 Start Date") }
                    }
                    .scrollContentBackground(.hidden)
                    .scrollDismissesKeyboard(.interactively)
                    .padding(.bottom, 100)

                    bottomBar
                }
            }
            .navigationTitle("Create Bottle")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                            ToolbarItem(placement: .topBarLeading) {
                                Button {
                                    dismiss()
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 24))
                                        .foregroundStyle(.secondary)
                                        .symbolRenderingMode(.hierarchical)
                                }
                            }
                        }
            .alert("Please fill in Goal and Participants' names 💡",
                   isPresented: $showAlert) {
                Button("OK") {}
            }
        }
    }
    
    private var bottomBar: some View {
        HStack {
            Button {
                if goal.isEmpty || userA.isEmpty || userB.isEmpty {
                    showAlert = true
                    return
                }
                store.createBottle(
                    goal: goal,
                    totalHours: totalHours,
                    reward: reward,
                    userA: userA,
                    userB: userB,
                    startDate: startDate
                )
                dismiss()
                
            } label: {
                Label("Create Bottle", systemImage: "sparkles")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimaryCuteButtonStyle())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial)
    }
}

