//
//  ImageManager.swift
//  MdEditor
//
//  Created by Zack Williams on 19-11-2026.
//

import SwiftUI
import MarkdownView

struct RelativeLocalImageRenderer: MarkdownImageRenderer {
    func makeBody(configuration: Configuration) -> some View {
        ImageView(
            inputUrl: configuration.url,
            altText: configuration.alternativeText ?? ""
        )
        .id(configuration.url)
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
