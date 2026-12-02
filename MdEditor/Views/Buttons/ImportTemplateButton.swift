//
//  ImportTemplateButton.swift
//  MdEditor
//
//  Created by Zack Williams on 02-12-2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct ImportTemplateButton: View {
    @Binding var template: Template
    @Binding var errorHandler: ErrorHandler

    @State private var showImporter = false
    @State private var showImporterDialog = false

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

    private var confirmImportButton: some View {
        Button("Import") {
            showImporter = true
            showImporterDialog = false
        }
    }

    private var importButton: some View {
        Button("Import", systemImage: "folder") {
            if template.templateString.isEmpty {
                showImporter = true
            } else {
                showImporterDialog = true
            }
        }
    }

    var body: some View {
        importButton
            .confirmationDialog(
                "Overwrite existing content?",
                isPresented: $showImporterDialog,
            ) {
                confirmImportButton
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
}

#Preview {
    ImportTemplateButton(
        template: .constant(.plainTemplate),
        errorHandler: .constant(.init())
    )
}
