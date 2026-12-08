//
//  SendDetails.swift
//  MdEditor
//
//  Created by Zack Williams on 08-12-2026.
//

struct SendDetails {
    var title: String = ""
    var credentials: EmailCredentials? = nil
    var template: Template? = nil
    var style: Style? = nil
    var previewText: String = ""
    var includePreview: Bool = false
    var sendToMe: Bool = true
    var addresses: [Address] = [.init(address: "")]

    func build(document: MarkdownDocument) throws -> String {
        guard let template = self.template else {
            fatalError("Invalid template")
        }

        guard let style = self.style else {
            fatalError("No style selected")
        }

        return template.fill(
            title: title,
            document: document,
            includePreview: includePreview,
            previewText: previewText,
            style: style
        )
    }

    var emptyFields: Bool {
        title.isEmpty && addresses.allSatisfy({ $0.address.isEmpty })
            && credentials == nil && template == nil && style == nil
    }

    func getAccount() throws -> EmailAccount {
        guard let credentials = self.credentials else {
            fatalError("No credentials selected")
        }

        return EmailAccount(credentials: credentials, server: EMailServer())
    }
}
