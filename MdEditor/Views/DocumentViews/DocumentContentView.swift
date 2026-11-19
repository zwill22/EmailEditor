//
//  DocumentView.swift
//  MdEditor
//
//  Created by Zack Williams on 22-10-2026.
//

import MarkdownView
import SwiftUI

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

    @Binding var content: String
    @Binding var path: URL?

    private var imageManager = ImageManager()

    private var markdownView: some View {
        MarkdownText(
            imageManager.fixImagePath(content, path: path?.path())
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
        content: .constant(MarkdownDocument.sample.content),
        path: .constant(nil)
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
