//
//  Template.swift
//  MdEditor
//
//  Created by Zack Williams on 29-10-2026.
//

import Foundation
import SwiftData

@Model
class Template {
    var name: String
    var path: String
    var templateString: String

    var style: Style

    func fill(
        title: String,
        document: MarkdownDocument,
        includePreview: Bool,
        previewText: String
    ) -> String {
        var output = templateString

        let content = document.asHtml(style: style)

        output.replace("{{title}}", with: title)
        output.replace("{{content}}", with: content)
        output.replace("{{previewText}}", with: previewText)

        return output
    }

    init(path: String) throws {
        self.path = path

        let url = URL(filePath: path)

        let filename = url.lastPathComponent
        if filename.isEmpty {
            fatalError("Filename is empty")
        }

        self.name = String(filename.split(separator: ".")[0]).capitalized(
            with: .current
        )

        guard let data = try? Data(contentsOf: url) else {
            throw EditorError.fileReadError(filename: url.path())
        }

        guard let contentStr = String(data: data, encoding: .utf8) else {
            throw EditorError.fileEncodingError(filename: url.path())
        }

        self.templateString = contentStr

        let templateRegex = Regex(pattern: #"\{\{(\w+)\}\}"#)

        let variables = templateRegex.extractAll(inputString: contentStr)

        let requiredVariables = Set([
            "title", "content", "previewText",
        ])

        if !requiredVariables.isSubset(of: variables) {
            fatalError("Invalid template")
        }

        self.style = Style(
            code: [
                "color": "#212529",
                "font-size": "87.5%",
                "display": "inline",
                "background": "#f8f8f8",
                "font-family": "SFMono-Regular,Menlo,Monaco,Consolas,monospace",
                "word-wrap": "break-word",
            ],
            pre: [
                "color": "#212529",
                "font-size": "87.5%",
                "display": "block",
                "background": "#f8f8f8",
                "font-family": "SFMono-Regular,Menlo,Monaco,Consolas,monospace",
                "padding-top": "10px",
                "padding-right": "10px",
                "padding-left": "10px",
                "padding-bottom": "1px",
                "margin-bottom": "20px",
                "word-wrap": "break-word",
            ],
            blockquote: [
                "background": "#f9f9f9",
                "border-left": "10px solid #ccc",
                "margin": "1.5em 10px",
                "padding": "1em 10px",
            ]
        )
    }
}
