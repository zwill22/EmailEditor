//
//  NewTemplateView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftData
import SwiftUI

struct NewTemplateView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer
    @Environment(\.openWindow) private var openWindow

    @State private var newTemplate: Template = .empty
    @State private var valid = false

    private func validate() {
        self.valid = newTemplate.isValid()
    }

    private var resetButton: some View {
        Button("Reset", systemImage: "arrow.counterclockwise") {
            self.newTemplate = .empty
        }
        .disabled(newTemplate.isEmpty)
    }

    private var previewButton: some View {
        Button("Preview", systemImage: "magnifyingglass") {
            let htmlString = newTemplate.fill(
                title: "Title",
                document: .example,
                includePreview: false,
                previewText: ""
            )

            openWindow(id: "htmlPreview", value: htmlString)
        }.disabled(!valid)
    }

    private var cancelButton: some View {
        Button("Cancel", systemImage: "x.circle") {
            dismiss()
        }
    }

    private var addButton: some View {
        Button("Add", systemImage: "plus.circle") {
            dataContainer.context.insert(newTemplate)

            do {
                try dataContainer.context.save()
                dismiss()
            } catch {
                // Don't dismiss
            }
        }
        .disabled(!valid)
    }

    @ToolbarContentBuilder
    private var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .automatic) {
            resetButton
        }

        ToolbarItem(placement: .automatic) {
            previewButton
        }

        ToolbarItem(placement: .cancellationAction) {
            cancelButton
        }

        ToolbarItem(placement: .confirmationAction) {
            addButton
        }
    }

    var body: some View {
        NavigationStack {
            EditTemplateContentsView(template: $newTemplate)
                .onChange(of: newTemplate.values) {
                    validate()
                }
                .toolbar {
                    toolbarContent
                }
        }
        .padding()
    }
}

#Preview {
    NewTemplateView()
}
