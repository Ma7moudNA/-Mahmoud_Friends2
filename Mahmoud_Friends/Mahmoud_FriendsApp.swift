//
//  Mahmoud_FriendsApp.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import SwiftUI
import FirebaseCore

@main
struct Mahmoud_FriendsApp: App {

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

