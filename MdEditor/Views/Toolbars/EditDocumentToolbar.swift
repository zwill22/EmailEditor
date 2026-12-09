//
//  EditDocumentToolbar.swift
//  MdEditor
//
//  Created by Zack Williams on 17-11-2026.
//

import SwiftData
import SwiftUI
import UniformTypeIdentifiers

struct EditDocumentToolbar: ToolbarContent {
    @Binding var document: MarkdownDocument
    @Binding var editing: Bool

    @Binding var content: String
    @Binding var location: URL?
    @Binding var errorHandler: ErrorHandler

    @State private var showFileExporter: Bool = false

    @Environment(DataContainer.self) private var dataContainer

    private func exportDocument() {
        do {
            try document.save()
            dismiss()
        } catch {
            showFileExporter = true
        }
    }

    private func update() throws {
        document.content = content
        document.location = location
        document.timestamp = .now

        dataContainer.context.insert(document)

        try dataContainer.context.save()

        if document.location != nil {
            exportDocument()
        } else {
            dismiss()
        }
    }

    private func updateExport(at url: URL) {
        document.content = content
        document.location = url
        document.timestamp = .now

        dataContainer.context.insert(document)

        do {
            try dataContainer.context.save()

            dismiss()
        } catch {
            errorHandler.handle(error)
        }
    }

    private func unchanged() -> Bool {
        return content == document.content && document.location == location
    }

    private func dismiss() {
        editing = false
    }

    @ViewBuilder
    private var exportButtons: some View {
        ReExportButton(document: $document, errorHandler: $errorHandler)
            .disabled(unchanged())
        ExportAsButton(document: $document, errorHandler: $errorHandler)
    }

    private var exportOptions: some View {
        exportButtons
            .fileExporter(
                isPresented: $showFileExporter,
                document: document,
                contentType: .markdown,
                defaultFilename: document.filename,
            ) { result in
                switch result {
                case .success(let url):
                    updateExport(at: url)
                case .failure(let error):
                    errorHandler.handle(error)
                }
            }
    }
    var body: some ToolbarContent {
        ToolbarItemGroup(placement: .automatic) {
            exportOptions
        }

        EditingToolbar(
            dismiss: dismiss,
            unchanged: unchanged,
            update: update,
            errorHandler: $errorHandler
        )
    }
}
