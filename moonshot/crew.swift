//
//  crew.swift
//  first_project
//
//  Created by Mian Faseeh on 13/11/2026.
//

import Foundation

struct crewRoll : Codable {
    let name: String
    let role: String
}

struct Mission : Codable , Identifiable{
    let id : Int
    let crew : [crewRoll]
    let launchDate: Date?
    let description: String
    
    var displayName: String {
        "Apollo \(id)"
    }
    
    var image: String {
        "apollo\(id)"
    }
    
    var formattedDate: String {
        launchDate?.formatted(date: .abbreviated, time: .omitted) ?? "N/A"
    }

}
