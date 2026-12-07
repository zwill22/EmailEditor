//
//  EditTemplateContentsView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftUI

struct EditTemplateContentsView: View {
    @Binding var template: Template

    @State private var showStyleEditor = false

    @State private var errorHandler = ErrorHandler()

    let guidance =
        "Templates must have unique names and have unique contents or style"

    private var importButton: some View {
        ImportTemplateButton(template: $template, errorHandler: $errorHandler)
    }

    private var styleButton: some View {
        Button("Styles", systemImage: "paintbrush.pointed") {
            showStyleEditor = true
        }
        .sheet(isPresented: $showStyleEditor) {
            StyleEditor(style: .constant(.default))
        }
    }

    private var info: some View {
        InfoButton(message: guidance)
    }

    private var additionalOptions: some View {
        HStack {
            importButton

            styleButton

            info
        }
    }

    var body: some View {
        Form {
            TextField("Name", text: $template.name)

            LabeledContent("Contents") {
                CodeEditor(content: $template.templateString)
                    .frame(
                        minWidth: 320,
                        maxWidth: .infinity,
                        minHeight: 320,
                        maxHeight: .infinity,
                        alignment: .leading
                    )
                    .cornerRadius(8)
                    .font(.title3)

            }

            additionalOptions
        }
        .alert(isPresented: $errorHandler.hasError, error: errorHandler.error) {
        }
        .padding(.vertical)
    }
}

#Preview {
    EditTemplateContentsView(template: .constant(.plainTemplate))
}
