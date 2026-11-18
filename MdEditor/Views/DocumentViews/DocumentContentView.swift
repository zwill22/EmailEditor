//
//  DocumentView.swift
//  MdEditor
//
//  Created by Zack Williams on 22-10-2026.
//

import MarkdownView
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
        if let img = self.image {
            img.resizable().aspectRatio(contentMode: .fit)
        } else {
            fallback
        }
    }
}

struct RelativeLocalImageRenderer: MarkdownImageRenderer {
    func makeBody(configuration: Configuration) -> some View {
        ImageView(
            url: configuration.url,
            altText: configuration.alternativeText ?? ""
        )
    }
}

struct ImageManager {

    private var regex = Regex(
        pattern:
            "!\\[(.*)\\]\\(((?:\\.{1,2}\\/)?(?:[\\w.-]+\\/)*[\\w.-]+)"
    )

    private var renderer = RelativeLocalImageRenderer()

    private func pathString(path: String?) -> String {
        if let filepath = path {
            return URL(filePath: filepath).standardized
                .deletingLastPathComponent()
                .path()
        }

        return URL(filePath: "").path()
    }

    func fixImagePath(_ content: String, path: String?) -> String {
        let filepath = pathString(path: path)

        let output =
            regex.replace(
                inputString: content,
                substitutionString: "![$1](relativePath://\(filepath)$2"
            )

        print(output)

        return output
    }

    var rendererRegistration: MarkdownElementRendererRegistration {
        return .image(renderer, urlScheme: "relativePath")
    }
}

struct DocumentContentView: View {
    @AppStorage("codeTheme") private var codeTheme: CodeTheme = .xcode
    @AppStorage("blockQuoteTheme") private var blockQuoteTheme:
        BlockQuoteTheme = .github

    var content: String
    var path: String?

    private var imageManager = ImageManager()

    private var markdownView: some View {
        MarkdownText(
            imageManager.fixImagePath(content, path: path)
        )
    }

    @ViewBuilder
    var markdownTextView: some View {
        AnyView(
            markdownView
                .markdownTableStyle(.github)
                .markdownBlockQuoteStyle(blockQuoteTheme.style)
                .markdownCodeBlockStyle(
                    .default(
                        lightTheme: codeTheme.lightTheme,
                        darkTheme: codeTheme.darkTheme
                    )
                )
                .markdownElementRenderer(imageManager.rendererRegistration)
        )
    }

    var body: some View {
        VStack {
            if content.isEmpty {
                Spacer()

                ContentUnavailableView(
                    "Empty document",
                    systemImage: "long.text.page.and.pencil",
                    description: Text("Type document to render here")
                )

                Spacer()
            } else {
                ScrollView {
                    markdownTextView
                }

                Spacer()
            }
        }
        .frame(minWidth: 0, maxWidth: .infinity)
        .padding()
    }
}

#Preview {
    DocumentContentView(
        content: MarkdownDocument.sample.content
    )
}

#Preview("Code Preview") {
    DocumentContentView(
        content: MarkdownDocument.codeSample.content
    )
}

#Preview("Quote Preview") {
    DocumentContentView(
        content: MarkdownDocument.sampleData[4].content
    )
}
