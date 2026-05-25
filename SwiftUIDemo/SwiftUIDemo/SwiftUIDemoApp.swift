//
//  SwiftUIDemoApp.swift
//  SwiftUIDemo
//
//  Created by Zachary Heusinkveld on 5/24/26.
//

import DesignSystem
import SwiftUI

@main
struct SwiftUIDemoApp: App {
    @StateObject private var appearance = AppearanceStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appearance)
                // Theme switching source of truth. Keep global theme injection here.
                .theme(appearance.selectedTheme, scale: appearance.selectedScale)
        }
    }
}
