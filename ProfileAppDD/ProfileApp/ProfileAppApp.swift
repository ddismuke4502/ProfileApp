//
//  ProfileAppApp.swift
//  ProfileApp
//
//  Created by Mac on 17/09/25.
//

import SwiftUI

@main
struct ProfileAppApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
    }
}
struct RootView: View {
    var body: some View {
        NavigationStack {
            LoginScreen()
        }
    }
}
