//
//  DataContainer.swift
//  MdEditor
//
//  Created by Zack Williams on 21-10-2026.
//

import SwiftData
import SwiftUI

@Observable
@MainActor
class DataContainer {
    let modelContainer: ModelContainer

    var context: ModelContext {
        modelContainer.mainContext
    }

    init(includeSample: Bool = false) {
        let schema = Schema([
            MarkdownDocument.self,
            EmailCredentials.self,
            Template.self,
            Style.self
        ])

        let modelConfiguration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: includeSample
        )

        do {
            modelContainer = try ModelContainer(
                for: schema,
                configurations: [modelConfiguration]
            )

            if includeSample {
                loadSamples()
            }

            let templateDescriptor = FetchDescriptor<Template>()
            guard try modelContainer.mainContext.fetch(templateDescriptor).count == 0 else {
                try context.save()
                return
            }
           
            context.insert(Template.plainTemplate)
            context.insert(Style.default)
            try context.save()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }

    private func loadSamples() {
        for message in MarkdownDocument.sampleData {
            context.insert(message)
        }
        
        for account in EmailCredentials.sampleData {
            context.insert(account)
        }
        
        for template in Template.sampleData {
            context.insert(template)
        }
        
        context.insert(Style.default)
        context.insert(Style.none)
    }
}

private let sampleContainer = DataContainer(includeSample: true)

extension View {
    func sampleDataContainer() -> some View {
        self.environment(sampleContainer).modelContainer(
            sampleContainer.modelContainer
        )
    }
}
