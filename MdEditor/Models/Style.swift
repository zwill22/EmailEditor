//
//  Style.swift
//  MdEditor
//
//  Created by Zack Williams on 24-11-2026.
//

import Foundation
import SwiftData

private func join(_ dict: [String: String]) -> String {
    return dict.map({ k, v in
        "\(k):\(v);"
    }).joined(separator: " ")
}

@Model
class Style {
    var name: String

    var code: String
    var pre: String
    var blockquote: String
    var permenant: Bool

    var allEmpty: Bool {
        code.isEmpty && pre.isEmpty && blockquote.isEmpty
    }

    func get(_ key: String) -> String? {
        if key == "code" {
            return code
        }

        if key == "pre" {
            return pre
        }

        if key == "blockquote" {
            return blockquote
        }

        return nil
    }

    init(
        name: String,
        code: String,
        pre: String,
        blockquote: String,
        permenant: Bool = false
    ) {
        self.name = name
        self.code = code
        self.pre = pre
        self.blockquote = blockquote
        self.permenant = permenant
    }

    init(
        name: String,
        code: [String: String],
        pre: [String: String],
        blockquote: [String: String],
        permenant: Bool = false
    ) {
        self.name = name
        self.code = join(code)
        self.pre = join(pre)
        self.blockquote = join(blockquote)
        self.permenant = permenant
    }
}

extension Style {
    func isUnique(in context: ModelContext) -> Bool {
        let predicate = #Predicate<Style> { style in
            style.name == name
        }

        var descriptor = FetchDescriptor<Style>(predicate: predicate)
        descriptor.fetchLimit = 1

        do {
            let count = try context.fetchCount(descriptor)
            return count == 0
        } catch {
            return false
        }
    }

    func update(other: Style) {
        self.name = other.name
        self.code = other.code
        self.pre = other.pre
        self.blockquote = other.blockquote
    }

    static var `default`: Style {
        .init(
            name: "Default",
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
            ],
            permenant: true
        )
    }

    static var none: Style {
        .init(name: "", code: "", pre: "", blockquote: "")
    }
}
