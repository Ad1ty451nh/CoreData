//
//  Persistence.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//

import CoreData

struct PersistenceController {

    static let shared = PersistenceController()

    static let preview: PersistenceController = {
        PersistenceController(inMemory: true)
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {

        let container = NSPersistentContainer(name: "Pokemon_Pulse")

        if inMemory {
            container.persistentStoreDescriptions.first!.url =
                URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in

            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true

        self.container = container
    }
}
