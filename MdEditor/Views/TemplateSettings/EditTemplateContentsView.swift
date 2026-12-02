//
//  EditTemplateContentsView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct EditTemplateContentsView: View {
    @Binding var template: Template

    @State private var showImporter = false
    @State private var showStyleEditor = false
    @State private var showImporterDialog = false

    @State private var errorHandler = ErrorHandler()

    let guidance =
        "Templates must have unique names and have unique contents or style"

    private func from(url: URL) {
        do {
            let content = try loadContent(url: url)

            template.templateString = content
        } catch {
            errorHandler.handle(error)
        }
    }

    private var hbs: UTType = .init(
        filenameExtension: "hbs"
    )!

    private var importButton: some View {
        Button("Import") {
            showImporter = true
            showImporterDialog = false
        }
    }

    private var loadButton: some View {
        Button("Import", systemImage: "folder") {
            if template.templateString.isEmpty {
                showImporter = true
            } else {
                showImporterDialog = true
            }
        }
        .confirmationDialog(
            "Overwrite existing content?",
            isPresented: $showImporterDialog,
        ) {
            importButton
        }
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.html, hbs]
        ) { result in
            switch result {
            case .success(let selectedUrl):
                from(url: selectedUrl)
            case .failure(let error):
                errorHandler.handle(error)
            }
        }

    }

    private var styleButton: some View {
        Button("Styles", systemImage: "paintbrush.pointed") {
            showStyleEditor = true
        }
        .sheet(isPresented: $showStyleEditor) {
            StyleEditor(style: $template.style)
        }
    }

    private var info: some View {
        InfoButton(message: guidance)
    }

    private var additionalOptions: some View {
        HStack {
            loadButton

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
