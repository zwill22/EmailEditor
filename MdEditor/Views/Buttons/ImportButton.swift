//
//  ImportButton.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import SwiftData
import SwiftUI
import UniformTypeIdentifiers

struct ImportButton: View {
    @State private var showImporter = false

    @Binding var errorHandler: ErrorHandler
    @Environment(DataContainer.self) private var dataContainer

    private func importFile(_ url: URL) {
        do {
            let newDocument: MarkdownDocument = try .load(url: url)
            print(newDocument)

            dataContainer.context.insert(newDocument)

            try dataContainer.context.save()
        } catch {
            errorHandler.handle(error)
        }
    }

    private func importFiles(urls: [URL]) {
        urls.forEach { url in
            print("Importing... \(url.absoluteString)")
            importFile(url)
        }
    }

    var body: some View {
        Button("Import", systemImage: "square.and.arrow.down.on.square") {
            showImporter = true
        }.fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.markdown, .text],
            allowsMultipleSelection: true
        ) { result in
            switch result {
            case .success(let urls):
                importFiles(urls: urls)
            case .failure(let error):
                print(error.localisedDescription)
            }
        }
    }
}

#Preview {
    ImportButton(errorHandler: .constant(ErrorHandler()))
}
