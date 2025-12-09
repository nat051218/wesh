//
//  BottleStore.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//
import Foundation
import SwiftUI
import Combine //when smt happens, do smt

final class BottleStore: ObservableObject { //UI updates automatically according to Bottle Store
    @Published var bottle: Bottle? //Published = when bottle changes update all the views
    @AppStorage("totalFocusHours") var totalFocusHours: Int = 0
    
    private let key = "wesh_bottle"
    
    init() {
        load() //loads saved data
    }
    
    func load() {
        if let data = UserDefaults.standard.data(forKey: key) {
            let decoder = JSONDecoder()
            if let decodedBottle = try? decoder.decode(Bottle.self, from: data) { //decode the data back into a Bottle
                self.bottle = decodedBottle
                return
            }
        }
        self.bottle = nil //no bottle yet
    }
        
    func save() {
        guard let bottle = bottle else {
            UserDefaults.standard.removeObject(forKey: key) //remove saved data if bottle is nil(been deleted)
            return
        }
        if let data = try? JSONEncoder().encode(bottle) { //convert bottle into JSON
            UserDefaults.standard.set(data, forKey: key)
        }
    }
        
    func createBottle(goal: String, totalHours: Int, reward: String, userA: String, userB: String, startDate: Date) {
        let new = Bottle(
            goal: goal,
            totalHours: totalHours,
            reward: reward,
            userA: userA,
            userB: userB,
            startDate: startDate,
            currentHours: 0,
            endDate: nil,
            hoursA: 0,
            hoursB: 0
        )
        self.bottle = new
        save()
    }
    
    func addHours(_ hours: Int) {
        guard var current = bottle else { return }
        current.currentHours += hours
        if current.currentHours >= current.totalHours {
            current.currentHours = current.totalHours
            current.endDate = Date()
        }
        self.bottle = current
        save()
    }
    
    func resetBottle() {
        bottle = nil
        save()
    }
}


//sync between 2 users
extension BottleStore {
    func exportProgressString() -> String {
        guard let b = bottle else { return "NO-BOTTLE" }
        
        let parts = [
            "WESH",
            Date().formatted(.iso8601),   // timestamp
            "A:\(b.hoursA)",
            "B:\(b.hoursB)",
            "goal:\(b.totalHours)",
            "unlocked:\(b.isUnlocked)"
        ]
        
        return parts.joined(separator: "|")
    }
    
    func importProgress(from string: String) {
        let components = string.split(separator: "|").map { String($0) }
        guard components.count >= 6 else { return } //<6 = the string is invalid
        
        let aHours = Int(components[2].replacingOccurrences(of: "A:", with: "")) ?? 0
        let bHours = Int(components[3].replacingOccurrences(of: "B:", with: "")) ?? 0
        let goal = components[4].replacingOccurrences(of: "goal:", with: "")
        let isUnlocked = components[5].replacingOccurrences(of: "unlocked:", with: "") == "true"
            
        // Merge logic (sum hours)
        if var current = bottle {
            current.hoursA = max(current.hoursA, aHours) //prevents hour counts from going backward
            current.hoursB = max(current.hoursB, bHours)
            current.currentHours = max(current.hoursA + current.hoursB, current.currentHours)
           
            if current.isUnlocked {
                   current.endDate = current.endDate ?? Date()
               }
            
            bottle = current
            save()
        }
    }
}

    
