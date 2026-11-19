//
//  AccessButton.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import Combine
import SwiftUI
import UniformTypeIdentifiers

struct AccessButton: View {
    @Binding var url: URL
    @Binding var image: NSImage?
    @Binding var errorDescription: String

    @State private var fetching = false
    @State private var showImporter = false

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    private func checkURL(_ inputUrls: [URL]) -> Bool {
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

        guard url.startAccessingSecurityScopedResource() else {
            errorDescription = "Access denied."
            return
        }

        guard let data = try? Data(contentsOf: url) else {
            errorDescription = "Unable to access image data"
            return
        }

        url.stopAccessingSecurityScopedResource()
        
        if let im = NSImage(data: data) {
            errorDescription = ""
            image = im
        } else {
            errorDescription = "Could not convert image to NSImage"
        }
    }
    
    private func fetch() {
        if !fetching {
            fetching = true
            fetchImage()
            fetching = false
        }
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
                        if !fetching {
                            fetching = true
                            fetchImage()
                            fetching = false
                        }
                    }
                case .failure(let error):
                    errorDescription = error.localisedDescription
                }
            }
            .buttonStyle(.glass)
        }
        .onReceive(timer) { time in
            if image == nil {
                fetch()
            }
        }
        .onAppear {
            fetch()
        }
    }
}
