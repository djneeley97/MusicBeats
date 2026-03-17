//
//  MusicBeatsApp.swift
//  MusicBeats
//
//  Created by daniel neeley on 3/16/26.
//

import SwiftUI
import CoreData

@main
struct MusicBeatsApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
