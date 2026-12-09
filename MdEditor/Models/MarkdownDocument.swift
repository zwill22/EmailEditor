//
//  MarkdownDocument.swift
//  MdEditor
//
//  Created by Zack Williams on 21-10-2026.
//

import Foundation
import SwiftData

func toText<StringType>(markdown: StringType) -> String
where StringType: StringProtocol {
    guard let attributed = try? AttributedString(markdown: String(markdown))
    else {
        return String(markdown)
    }

    // Extract raw string
    return String(attributed.characters)
}

@Model
class MarkdownDocument {
    var content: String
    var timestamp: Date

    var location: URL?

    var addresses: [Address]
    var subject: String

    var start: String {
        let textRegex = Regex(pattern: ##"^([^#\n_>!`\*].+)$"##)

        if let groups = textRegex.extractFirst(inputString: content) {
            return toText(markdown: groups[0])
        }

        if let substring = content.split(
            maxSplits: 1,
            whereSeparator: \.isNewline
        ).first {
            return toText(markdown: substring)
        }

        return "Empty document"
    }

    var title: String {
        let titleRegex = Regex(pattern: ##"^# (.+)$"##)

        if let groups = titleRegex.extractFirst(inputString: content) {
            return toText(markdown: groups[0])
        } else if !subject.isEmpty {
            return subject
        } else {
            return start
        }
    }

    var filename: String {
        location?.lastPathComponent ?? "document.md"
    }

    func asHtml(style: Style) -> String {
        var generator = HtmlGenerator()

        return generator.toHtml(markdown: content, style: style)
    }

    func getPreview(include: Bool, text: String) -> String {
        let preview = include ? text : ""

        if preview.isEmpty {
            return self.start
        }

        return preview
    }

    func fill(with other: MarkdownDocument) {
        self.content = other.content
        self.addresses = other.addresses
        self.subject = other.subject
        self.timestamp = other.timestamp
        self.location = other.location
    }

    func send(using details: SendDetails) throws {
        let email = try details.build(document: self)

        let account = try details.getAccount()

        var addresses = details.addresses.map { address in
            address.address
        }

        guard let credentials = details.credentials else {
            fatalError("No credentials in details")
        }

        if details.sendToMe {
            addresses.append(credentials.emailAddress.address)
        }

        let emailDetails = EmailDetails(
            text: content,
            email: email,
            addresses: addresses,
            subject: details.title
        )

        var err: EditorError? = nil

        Task {
            do {
                try await account.send(details: emailDetails)
            } catch {
                err = EditorError.sendEmailError(error: error)
            }
        }

        if let error = err {
            throw error
        }

        subject = details.title
        details.addresses.forEach { address in
            self.addresses.append(address)
        }
    }

    init(
        content: String = "",
        addresses: [String] = [],
        subject: String = "",
        timestamp: Date = .now
    ) {
        self.content = content
        self.addresses = addresses.map({ address in
            Address(address: address)
        })
        self.subject = subject
        self.timestamp = timestamp
        self.location = nil
    }
}

extension MarkdownDocument {
    static var example: MarkdownDocument = .init(
        content: """
            # Preview

            This shows the current settings. Here is a quote:

            > In the beginning, the Universe was created.
            > This has made a lot of people very angry and been widely regarded as a bad move.

            And some code:

            ```python

            class Example:

                def __init__(self, value):
                    self.value = value

            k = Example(42)

            print(f"k = {k}")
            ```
            """
    )
}
