//
//  DocumentView.swift
//  MdEditor
//
//  Created by Zack Williams on 22-10-2026.
//

import MarkdownView
import SwiftUI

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
        ZoomView {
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
        content: .constant(MarkdownDocument.codeSample.content),
        path: .constant(nil)
    )
}

#Preview("Quote Preview") {
    DocumentContentView(
        content: .constant(MarkdownDocument.sampleData[4].content),
        path: .constant(nil)
    )
}
