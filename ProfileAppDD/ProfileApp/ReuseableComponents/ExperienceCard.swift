//
//  ExperienceCard.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct ExperienceCard: View {
    let exp: Experience

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(exp.title)
                    .font(.headline)
                Spacer()
                Text("\(exp.startDate) to \(exp.endDate)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
            Text(exp.company)
                .foregroundStyle(.secondary)
            if let loc = exp.location {
                Text(loc)
                    .font(.footnote)
                    .foregroundStyle(.tertiary)
            }
            Text(exp.description)
                .font(.caption)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 16)
            .fill(Color(.systemBackground)))
        .overlay(RoundedRectangle(cornerRadius: 16)
            .strokeBorder(Color.black.opacity(0.05)))
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
    }
}
