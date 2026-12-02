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
    
    var templateString: String

    var permenant: Bool

    var style: Style

    var values: [String] {
        return [name, templateString]
    }
    
    var anyEmpty: Bool {
        name.isEmpty || templateString.isEmpty
    }
    
    var allEmpty: Bool {
        name.isEmpty && templateString.isEmpty && style == .defaultStyle
    }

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

    init(name: String, template: String, permenant: Bool = false) {
        self.name = name
        self.templateString = template
        self.style = .defaultStyle
        self.permenant = permenant
    }
}

extension Template {
    func isUnique(in context: ModelContext) -> Bool {
        let predicate = #Predicate<Template> { template in
            template.name == name || template.templateString == templateString
        }

        var descriptor = FetchDescriptor<Template>(predicate: predicate)
        descriptor.fetchLimit = 1

        do {
            let count = try context.fetchCount(descriptor)
            print("Count == \(count)")
            return count == 0
        } catch {
            print("Failed to check for existing item: \(error)")
            return false
        }
    }
    
    func update(other: Template) {
        self.name = other.name
        self.templateString = other.templateString
        self.style = other.style
    }

    static var plainTemplate: Template = .init(
        name: "Plain",
        template: DataLoader.loadPlainTemplate(),
        permenant: true
    )

    static var blank: Template {
        .init(name: "", template: "")
    }
}
