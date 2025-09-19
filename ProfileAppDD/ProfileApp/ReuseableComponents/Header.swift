//
//  Header.swift
//  ProfileApp
//
//  Created by Consultant on 9/17/25.
//

import SwiftUI

struct ProfileHeader: View {
    let person: Person

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                Circle()
                    .fill(Color.blue)
                    .frame(width: 120, height: 120)
                Image(systemName: "person.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(.white)
            }
            Text(person.fullName)
                .font(.title2.bold())
            Text(person.title)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 4)
    }
}
