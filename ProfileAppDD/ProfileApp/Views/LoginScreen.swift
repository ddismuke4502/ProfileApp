//
//  LoginScreen.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct LoginScreen: View {
    @State private var isLoading = false
    @State private var navActive = false
    @State private var errorText: String?

    var body: some View {
        ZStack {
            VStack(spacing: 28) {
                ZStack { // ---- the user icon
                    Circle()
                        .fill(Color.blue.opacity(1.0))
                        .frame(width: 135, height: 135)

                    Circle()
                        .fill(Color.blue)
                        .frame(width: 122, height: 122)
                        .shadow(color: .blue.opacity(1), radius: 22, x: 0, y: 14)
                        .overlay(
                            Circle()
                                .stroke(.white.opacity(0.75), lineWidth: 0)
                                .blur(radius: 0.5)
                                .offset(y: 1)
                        )

                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                        .foregroundStyle(.white)
                }
                .accessibilityHidden(true)
                .padding(.vertical, 30)
                
                
                
                VStack(spacing: 8) { // --------- Title and Subtitle
                    Text("Profile App")
                        .font(.system(size: 36, weight: .bold, design: .none))
                        .tracking(0.2)

                    Text("Manage your professional profile")
                        .font(.callout)
                        .foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal, 28)

                Spacer()
                
                // --- The Login Button
                Button {
                    Task {
                        await fakeLogin()
                    }
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "person.fill")
                            .foregroundStyle(.white)
                        Text(isLoading ? "Signing in…" : "Login")
                            .fontWeight(.semibold)
                            .fontWidth(.expanded)
                            .foregroundStyle(.white)
                    }
                }
                .buttonStyle(PrimaryPillButtonStyle(isLoading: isLoading))
                .padding(.horizontal, 36)
                .disabled(isLoading)

                if let errorText {
                    Text(errorText).foregroundStyle(.red).padding(.top, -6)
                }

                Spacer()

                VStack(spacing: 2) {
                    Text("Demo App").foregroundStyle(.secondary)
                    Text("Built with SwiftUI").foregroundStyle(.tertiary)
                }
                .font(.footnote)
                .padding(.bottom, 8)
            }
            .navigationDestination(isPresented: $navActive) {
                ProfilePlating()
            }
        }
    }

    private func fakeLogin() async {
        errorText = nil
        isLoading = true
        try? await Task.sleep(nanoseconds: 800_000_000)
        isLoading = false
        navActive = true
    }
}
