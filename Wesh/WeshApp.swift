//
//  WeshApp.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//

import SwiftUI

@main
struct WeshApp: App {
    @StateObject private var store = BottleStore()
    
    var body: some Scene {
        WindowGroup {
            HomeView()
                .environmentObject(store) //accessible for all views
        }
    }
}
