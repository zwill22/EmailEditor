//
//  EditTemplateView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftData
import SwiftUI

struct EditTemplateView: View {
    @Binding var template: Template

    @State private var editedTemplate: Template = .blank

    @State private var errorHandler: ErrorHandler = .init()

    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer

    private var valid: Bool {
        return editedTemplate.isValid()
            && editedTemplate.isUnique(in: dataContainer.context)
    }

    private func dismissFn() {
        dismiss()
    }

    private func unchanged() -> Bool {
        return editedTemplate.name == template.name
            && editedTemplate.templateString == template.templateString
            && editedTemplate.style == template.style
    }

    private func updateFn() throws {
        template.update(other: editedTemplate)
        
        dataContainer.context.insert(template)

        try dataContainer.context.save()
    }

    private func disableSave() -> Bool {
        return !valid || unchanged()
    }

    @ToolbarContentBuilder
    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .automatic) {
            PreviewButton(template: $editedTemplate)
                .disabled(editedTemplate.anyEmpty)
        }
        
        EditingToolbar(
            dismiss: dismissFn,
            unchanged: unchanged,
            update: updateFn,
            disableSaveButton: disableSave,
            errorHandler: $errorHandler
        )
    }

    var body: some View {
        NavigationStack {
            EditTemplateContentsView(template: $editedTemplate)
                .toolbar {
                    toolbarContent
                }
        }
        .onAppear {
            editedTemplate.update(other: template)
        }
        .padding()
    }
}

#Preview {
    EditTemplateView(template: .constant(Template.sample))
        .sampleDataContainer()
}
