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
    // Names should be unique
    @Attribute(.unique) var name: String
    // Identical templates should not be used for different names
    @Attribute(.unique) var templateString: String

    var permenant = true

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

    func isValid() -> Bool {
        let templateRegex = Regex(pattern: #"\{\{(\w+)\}\}"#)

        let variables = templateRegex.extractAll(inputString: templateString)

        let requiredVariables = Set([
            "title", "content", "previewText",
        ])

        return requiredVariables.isSubset(of: variables)
    }

    init(name: String, template: String) {
        self.name = name
        self.templateString = template
        self.style = .defaultStyle
    }
}

extension Template {
    static var plainTemplate: Template = .init(
        name: "Plain",
        template: DataLoader.loadPlainTemplate()
    )

    static var empty: Template = .init(name: "", template: "")
}
