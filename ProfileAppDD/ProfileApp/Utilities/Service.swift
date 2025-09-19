//
//  Service.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//
import Foundation

class Service {
    static func loadProfile() throws -> ProfileModel {
        guard let url = Bundle.main.url(forResource: "profileDameion", withExtension: "json") else {
            throw NSError(domain: "Service", code: 1,
                          userInfo: [NSLocalizedDescriptionKey: "profileDameion.json not found. Check Target Membership & Copy Bundle Resources."])
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder()
            .decode(ProfileModel.self, from: data)
    }
}
