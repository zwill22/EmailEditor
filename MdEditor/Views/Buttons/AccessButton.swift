//
//  AccessButton.swift
//  MdEditor
//
//  Created by Zack Williams on 17-11-2026.
//

import SwiftUI
import UniformTypeIdentifiers
public import Combine

struct AccessButton: View {
    var url: URL

    @Binding var image: Image?

    @State private var imported: URL? = nil
    @State private var showImporter = false
    @State private var errorDescription = ""
    @State private var counter = 0
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    func checkURL(_ inputUrls: [URL]) -> Bool {
        for inputUrl in inputUrls {
            
            if inputUrl == url {
                return true
            }
        }
        
        errorDescription =
                    "Resource URL \(url) not in selection"
        
        return false
    }

    private func fetchImage() {
        errorDescription = ""
        
        guard url.startAccessingSecurityScopedResource() else {
            errorDescription = "Access denied."
            return
        }

        guard let data = try? Data(contentsOf: url) else {
            errorDescription = "Unable to access image data"
            return
        }

        if let im = NSImage(data: data) {
            image = Image(nsImage: im)
        } else {
            errorDescription = "Could not convert image to NSImage"
        }

        url.stopAccessingSecurityScopedResource()
    }

    private var importedString: String {
        if let importedUrl = imported {
            return importedUrl.absoluteString
        }

        return ""
    }

    var body: some View {
        VStack {
            Text(errorDescription)

            Button("Request Access") {
                showImporter = true
            }.fileImporter(
                isPresented: $showImporter,
                allowedContentTypes: [.image],
                allowsMultipleSelection: true
            ) { result in
                switch result {
                case .success(let selectedUrl):
                    if checkURL(selectedUrl) {
                        fetchImage()
                    }
                case .failure(let error):
                    errorDescription = error.localisedDescription
                }
            }
        }
        .onReceive(timer) { time in
            if counter != 5 {
                counter += 1
                return
            }
            
            if image == nil {
                fetchImage()
            }
        }
        .onAppear {
            fetchImage()
        }
    }
}
