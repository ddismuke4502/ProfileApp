//
//  ProfilePlating.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct ProfilePlating: View {
    @State private var data: ProfileModel?

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                if let data {
                    ProfileHeader(person: data.profile)

                    VStack(spacing: 12) {
                        LabeledField(title: "FIRST NAME", value: data.profile.firstName)
                        LabeledField(title: "LAST NAME", value: data.profile.lastName)
                        LabeledField(title: "EMAIL", value: data.profile.email, systemImage: "envelope.fill")
                        LabeledField(title: "PHONE NUMBER", value: data.profile.phone, systemImage: "phone.fill")
                    }
                    .padding(14)
                    .background(RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemGroupedBackground)))
                    .overlay(RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.black.opacity(0.05)))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Skills")
                            .font(.headline)
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 2), spacing: 12) {
                            ForEach(data.skills) {
                                SkillCard(skill: $0)
                            }
                        }
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Experience")
                            .font(.headline)
                        ForEach(data.experience) {
                            ExperienceCard(exp: $0)
                        }
                    }
                } else {
                    ProgressView()
                        .padding(.top, 40)
                }
            }
            .padding(16)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .task {
            load()
        }
    }

    private func load() {
        do {
            data = try Service.loadProfile()
        }
        catch {
            print("Failed to load profile: \(error)")
        }
    }
}
