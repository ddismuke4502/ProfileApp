//
//  Button.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct PrimaryPillButtonStyle: ButtonStyle {
    var isLoading: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(.headline, design: .rounded))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 35, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color.blue.opacity(0.98), Color.blue],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(.white.opacity(configuration.isPressed ? 0.25 : 0.5), lineWidth: 1)
            )
            .shadow(color: .blue.opacity(configuration.isPressed ? 0.12 : 0.25),
                    radius: configuration.isPressed ? 6 : 14,
                    y: configuration.isPressed ? 2 : 8)
            .scaleEffect(configuration.isPressed || isLoading ? 0.99 : 1)
            .animation(.spring(response: 0.22, dampingFraction: 0.86), value: configuration.isPressed)
    }
}
