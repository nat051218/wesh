//
//  Bottle.swift
//  Wesh
//
//  Created by natalee chen on 01/12/2025.
//

import Foundation //toolbox for Swift

struct Bottle: Codable {   //codable = can be converted into a specific format for storage
    var goal: String
    var totalHours: Int
    var photoData: Data? //allow users to upload their own photo
    var reward: String
    var userA: String
    var userB: String
    var startDate: Date
    var currentHours: Int
    var isUnlocked: Bool {
        currentHours >= totalHours
    }
    var endDate: Date?
    var hoursA: Int
    var hoursB: Int
}
