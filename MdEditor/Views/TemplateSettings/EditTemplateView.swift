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

    @State private var editedTemplate: Template = .empty

    @State private var errorHandler: ErrorHandler = .init()

    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer
    
    private var valid: Bool {
        return template.isValid()
    }

    private func dismissFn() {
        dismiss()
    }

    private func unchanged() -> Bool {
        return !template.hasChanges
    }

    private func updateFn() throws {
        dataContainer.context.insert(template)

        try dataContainer.context.save()
    }
    
    private func disableSave() -> Bool {
        return !valid || unchanged()
    }

    var toolbarContent: some ToolbarContent {
        EditingToolbar(
            dismiss: dismissFn,
            unchanged: unchanged,
            update: updateFn,
            disableSaveButton: disableSave,
            errorHandler: $errorHandler
        )
    }

    private var editView: some View {
        Form {
            TextField("Name", text: $template.name)
        }
        .padding(.vertical)
    }

    var body: some View {
        NavigationStack {
            EditTemplateContentsView(template: $template)
                .toolbar {
                    toolbarContent
                }
        }
        .padding()
    }
}

#Preview {
    EditTemplateView(template: .constant(Template.sample))
        .sampleDataContainer()
}
