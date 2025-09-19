//
//  SkillCard.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct SkillCard: View {
    let skill: Skill

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(skill.name)
                    .font(.headline)
                Spacer()
                Text("\(skill.years)y")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
            }
            Text(skill.category)
                .foregroundStyle(.secondary)
                .font(.caption)

            HStack(spacing: 6) {
                ForEach(0..<5, id: \.self) { i in
                    Circle()
                        .fill(i < skill.level ? Color.blue : Color.gray.opacity(0.3))
                        .frame(width: 8, height: 8)
                }
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 16).fill(Color(.secondarySystemGroupedBackground)))
    }
}
