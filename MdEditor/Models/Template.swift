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
    var contents: String

    private var requiredVariables = Set([
        "title", "content", "previewText",
    ])

    func fill(title: String, content: String, previewText: String) -> String {
        var output = contents
        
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

        self.contents = contentStr

        let templateRegex = Regex(pattern: #"\{\{(\w+)\}\}"#)

        let variables = templateRegex.extractAll(inputString: contentStr)

        if !requiredVariables.isSubset(of: variables) {
            fatalError("Invalid template")
        }
    }
}
