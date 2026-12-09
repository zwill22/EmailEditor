//
//  ExportButton.swift
//  MdEditor
//
//  Created by Zack Williams on 17-11-2026.
//

import SwiftData
import SwiftUI
import UniformTypeIdentifiers

struct ReExportButton: View {
    @Binding var document: MarkdownDocument
    @Binding var errorHandler: ErrorHandler

    @State private var showFileExporter = false

    private var image: String {
        document.location == nil
            ? "externaldrive.badge.xmark" : "externaldrive.badge.checkmark"
    }

    var body: some View {
        Button("Save", systemImage: image) {
            do {
                try document.save()
            } catch {
                showFileExporter = true
            }
        }
        .fileExporter(
            isPresented: $showFileExporter,
            document: document,
            contentType: .markdown,
            defaultFilename: document.filename
        ) { result in
            switch result {
            case .success(let url):
                document.location = url
            case .failure(let error):
                errorHandler.handle(error)
            }
        }
        .disabled(document.location == nil)

    }
}

struct ExportAsButton: View {
    @Binding var document: MarkdownDocument
    @Binding var errorHandler: ErrorHandler

    @State private var showFileExporter = false

    var body: some View {
        Button("Save to folder", systemImage: "externaldrive.badge.plus") {
            showFileExporter = true
        }
        .fileExporter(
            isPresented: $showFileExporter,
            document: document,
            contentType: .markdown,
            defaultFilename: document.filename
        ) { result in
            switch result {
            case .success(let url):
                document.location = url
            case .failure(let error):
                errorHandler.handle(error)
            }
        }
    }
}
