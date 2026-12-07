//
//  MarkdownConverter.swift
//  MdEditor
//
//  Created by Zack Williams on 03-11-2026.
//

import Foundation
import Ink

struct HtmlGenerator {
    private var parser = MarkdownParser()

    let modifiers: [String: Modifier.Target] = [
        "code": .inlineCode,
        "pre": .codeBlocks,
        "blockquote": .blockquotes,
    ]

    mutating func toHtml<StringType>(markdown: StringType, style: Style) -> String
    where StringType: StringProtocol {

        for (k, v) in modifiers {

            guard let styleString = style.get(k) else {
                fatalError("Key \(k) not in style")
            }

            let modifier = Modifier(target: v) { html, markdown in
                return html.replacingOccurrences(
                    of: "<\(k)>",
                    with: "<\(k) style=\"\(styleString)\">"
                )
            }

            self.parser.addModifier(modifier)

        }

        return parser.html(from: String(markdown))
    }
}
