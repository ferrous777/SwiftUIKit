//
//  SwiftUIDemoApp.swift
//  SwiftUIDemo
//
//  Created by Zachary Heusinkveld on 5/24/26.
//

import SwiftUIKit
import SwiftUI

@main
struct SwiftUIDemoApp: App {
    @StateObject private var appearance = AppearanceStore(selectedThemeId: DemoLaunchOptions.themeId)

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appearance)
                // Theme switching source of truth. Keep global theme injection here.
                .theme(appearance.selectedTheme, scale: appearance.selectedScale)
        }
    }
}

/// Where the demo starts. Debug builds read two launch arguments, so a screenshot script can
/// open any screen in any theme: `-demoTheme sumi -demoScreen essentials`.
enum DemoLaunchOptions {
    static var themeId: String {
        #if DEBUG
        if let id = UserDefaults.standard.string(forKey: "demoTheme") {
            return id
        }
        #endif
        return "paper"
    }

    static var screens: [ContentView.ComponentCatalogItem] {
        #if DEBUG
        if let name = UserDefaults.standard.string(forKey: "demoScreen"),
           let screen = ContentView.ComponentCatalogItem(rawValue: name) {
            return [screen]
        }
        #endif
        return []
    }
}
