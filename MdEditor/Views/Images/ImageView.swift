//
//  ImageView.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import Combine
import SwiftUI
import UniformTypeIdentifiers

struct ImageView: View {
    var inputUrl: URL
    var altText: String
    
    @State private var url: URL = URL(filePath: "")
    @State private var baseUrl: URL = URL(filePath: "")
    @State private var image: NSImage? = nil

    @State private var fetching = false
    @State private var imported: URL? = nil
    @State private var showImporter = false
    @State private var errorDescription = ""

    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()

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
            image = im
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

    private var accessButton: some View {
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
        }
        .onReceive(timer) { time in
            if image == nil && !fetching {
                fetching = true
                fetchImage()
                fetching = false
            }
        }
        .onAppear {
            image = nil
            fetching = true
            fetchImage()
            fetching = false
        }
    }

    private func placeholder(_ content: some View) -> some View {
        Rectangle().fill(.fill).frame(
            minWidth: 800,
            maxWidth: .infinity,
            minHeight: 300
        )
        .overlay {
            content
        }
    }

    private var path: String {
        let path = inputUrl.absoluteString.split(separator: "//")
            .last!

        return String(path)
    }

    private var unavailable: some View {
        ContentUnavailableView(
            url == baseUrl ? "" : url.path(),
            systemImage: "photo.artframe.circle",
            description: Text(altText)
        )
        .frame(maxWidth: .infinity)
    }

    private var fallback: some View {
        placeholder(
            VStack {
                unavailable

                if url != baseUrl {
                    accessButton
                }
            }.frame(maxWidth: .infinity)
        )
    }

    var body: some View {
        Group {
            if let img = self.image {
                Image(nsImage: img).resizable().aspectRatio(contentMode: .fit)
            } else {
                fallback
            }
        }
        .onAppear {
            url = URL(filePath: path)
        }
    }
}
