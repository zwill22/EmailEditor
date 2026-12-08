//
//  EmailView.swift
//  MdEditor
//
//  Created by Zack Williams on 26-10-2026.
//

import SwiftData
import SwiftUI

struct EmailView: View {
    @Binding var document: MarkdownDocument

    @State private var details: SendDetails = .init()
    @State private var errorHandler: ErrorHandler = .init()

    private var toolbarContent: some ToolbarContent {
        EmailToolbar(document: $document, details: $details)
    }

    private var addressSelector: some View {
        Section {
            if !document.addresses.isEmpty {
                Divider()

                AddressList(addresses: $document.addresses)

                Divider()
            }

            AddressEditor(addresses: $details.addresses)
                .frame(minWidth: 0, maxWidth: .infinity)
        }
    }

    private var accountMenu: some View {
        AccountPicker(selectedAccount: $details.credentials)
    }

    private func buildEmail() throws -> String {
        try details.build(document: document)
    }

    private var templateMenu: some View {
        TemplateStyleMenu(
            selectedTemplate: $details.template,
            selectedStyle: $details.style,
            errorHandler: $errorHandler,
            buildEmail: buildEmail
        )
    }

    var body: some View {
        Form {
            accountMenu

            TextField("Subject", text: $details.title)

            HStack {
                TextField("Preview", text: $details.previewText)
                    .disabled(!details.includePreview)

                Toggle("Include Preview", isOn: $details.includePreview)
                    .labelsHidden()
                    .toggleStyle(.switch)
            }

            addressSelector

            Divider()

            Toggle("Send to me", isOn: $details.sendToMe)

            templateMenu.padding(.top)
        }
        .toolbar {
            toolbarContent
        }
        .padding()
        .alert(isPresented: $errorHandler.hasError, error: errorHandler.error) {
        }
    }
}

#Preview {
    EmailView(document: .constant(.sample))
        .sampleDataContainer()
}
