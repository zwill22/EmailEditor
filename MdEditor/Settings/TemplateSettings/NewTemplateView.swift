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

    @State private var newTemplate: Template = .blank

    private var valid: Bool {
        return newTemplate.isValid()
            && newTemplate.isUnique(in: dataContainer.context)
    }

    private var resetButton: some View {
        Button("Reset", systemImage: "arrow.counterclockwise") {
            newTemplate = .blank
        }
        .disabled(newTemplate.allEmpty)
    }

    private var previewButton: some View {
        PreviewButton(template: $newTemplate).disabled(!valid)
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
            PreviewButton(template: $newTemplate)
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
