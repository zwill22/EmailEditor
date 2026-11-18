//
//  AccessButton.swift
//  MdEditor
//
//  Created by Zack Williams on 17-11-2026.
//

import SwiftUI
import UniformTypeIdentifiers

struct AccessButton: View {
    var url: URL

    @Binding var image: Image?

    @State private var imported: URL? = nil
    @State private var showImporter = false
    @State private var errorDescription = ""

    func checkURL(_ inputUrl: URL?) -> Bool {
        imported = inputUrl

        if let selectedUrl = inputUrl {
            if inputUrl == url {
                return true
            } else {
                errorDescription =
                    "Selected URL \(selectedUrl) did not match resource url: \(url)"
                return false
            }
        } else {
            errorDescription = "No URL selected!"
            return false
        }
    }

    private func fetchImage() {
        print("Requesting access to scoped resource...")
        guard url.startAccessingSecurityScopedResource() else {
            errorDescription = "Access denied."
            print("Access denied")
            return
        }

        print("Accessing data...")

        guard let data = try? Data(contentsOf: url) else {
            errorDescription = "Unable to access image data"
            print("Unable to access data")
            return
        }

        print("Data acquired, converting to image")

        if let im = NSImage(data: data) {
            print("NSImage generated, assigning to Image...")
            image = Image(nsImage: im)
        } else {
            errorDescription = "Could not convert image to NSImage"
            print("Unable to convert to NSImage")
        }

        print("Stopping access to url...")
        url.stopAccessingSecurityScopedResource()
        print("Access stopped")
    }

    private var importedString: String {
        if let importedUrl = imported {
            return importedUrl.absoluteString
        }

        return ""
    }

    var body: some View {
        VStack {
            Button("Request Access") {
                print("Opening importer...")
                showImporter = true
            }.fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: [.image]
            ) { result in
                print("Importer closed")
                switch result {
                case .success(let selectedUrl):
                    print("Importer successful: \(selectedUrl)")
                    if checkURL(selectedUrl) {
                        print("Selected URL matches resource...")
                        fetchImage()
                    }
                case .failure(let error):
                    print("Imported failed")
                    errorDescription = error.localisedDescription
                }
            }
            
            Text("Errors: \(errorDescription)")
        }
    }
}
