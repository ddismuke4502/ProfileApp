//
//  ProfileModel.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import Foundation

struct ProfileModel: Decodable {
    let profile: Person
    let skills: [Skill]
    let experience: [Experience]
}

struct Person: Decodable {
    let firstName: String
    let lastName: String
    let title: String
    let email: String
    let phone: String
    let summary: String?
    
    var fullName: String { "\(firstName) \(lastName)" }
}

struct Skill: Decodable, Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let years: Int
    let level: Int
}

struct Experience: Decodable, Identifiable {
    let id = UUID()
    let title: String
    let company: String
    let startDate: String 
    let endDate: String
    let location: String?
    let description: String
}
