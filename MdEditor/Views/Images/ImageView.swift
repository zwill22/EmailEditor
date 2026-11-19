//
//  ImageView.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import SwiftUI

struct ImageView: View {
    var inputUrl: URL
    var altText: String
    
    @State private var image: NSImage? = nil
    @State private var errorDescription = ""
    @State private var url: URL = URL(filePath: "")
    @State private var baseUrl: URL = URL(filePath: "")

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
                    AccessButton(
                        url: $url,
                        image: $image,
                        errorDescription: $errorDescription
                    )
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
