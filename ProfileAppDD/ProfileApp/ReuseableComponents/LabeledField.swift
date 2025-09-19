//
//  LabeledField.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct LabeledField: View {
    let title: String
    let value: String
    var systemImage: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            HStack(spacing: 8) {
                if let systemImage {
                    Image(systemName: systemImage)
                        .foregroundStyle(.secondary)
                }
                Text(value)
                    .font(.body)
                Spacer()
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 14)
                .fill(Color(.tertiarySystemGroupedBackground)))
        }
    }
}
