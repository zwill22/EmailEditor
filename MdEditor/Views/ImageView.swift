//
//  ImageView.swift
//  MdEditor
//
//  Created by Zack Williams on 18-11-2026.
//

import SwiftUI

struct ImageView: View {
    var url: URL
    var altText: String

    @State private var image: Image? = nil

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
        let path = url.absoluteString.split(separator: "//")
            .last!

        return String(path)
    }

    private var unavailable: some View {
        ContentUnavailableView(
            path,
            systemImage: "photo.artframe.circle",
            description: Text(altText)
        )
        .frame(maxWidth: .infinity)
    }

    private var fallback: some View {
        placeholder(
            VStack {
                unavailable

                AccessButton(url: URL(filePath: path), image: $image)
            }.frame(maxWidth: .infinity)
        )
    }

    var body: some View {
        Group {
            if let img = self.image {
                img.resizable().aspectRatio(contentMode: .fit)
            } else {
                fallback
            }
        }
    }
}
