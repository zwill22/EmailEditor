//
//  Style.swift
//  MdEditor
//
//  Created by Zack Williams on 24-11-2026.
//

import SwiftData

@Model
class Style {
    var code: [String: String]
    var pre: [String: String]
    var blockquote: [String: String]

    private func get(_ key: String) -> [String: String] {
        if key == "code" {
            return code
        }

        if key == "pre" {
            return pre
        }

        if key == "blockquote" {
            return blockquote
        }

        return [:]
    }

    func getString(_ key: String) -> String {
        let style = get(key)

        var out = ""
        for (k, v) in style {
            out += "\(k):\(v);"
        }

        return out
    }

    init(
        code: [String: String],
        pre: [String: String],
        blockquote: [String: String]
    ) {
        self.code = code
        self.pre = pre
        self.blockquote = blockquote
    }
}

extension Style {
    static var defaultStyle: Style = .init(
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
