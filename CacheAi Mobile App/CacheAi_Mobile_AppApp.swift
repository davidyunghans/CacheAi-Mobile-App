//
//  CacheAi_Mobile_AppApp.swift
//  CacheAi Mobile App
//
//  Created by David Yunghans on 1/20/26.
//

import SwiftUI
import SwiftData

@main
struct CacheAi_Mobile_AppApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
