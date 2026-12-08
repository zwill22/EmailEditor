//
//  EmailView.swift
//  MdEditor
//
//  Created by Zack Williams on 26-10-2026.
//

import SwiftData
import SwiftUI

struct EmailView: View {
    @Environment(\.dismiss) private var dismiss

    @Binding var document: MarkdownDocument

    @State private var selectedAccount: EmailCredentials? = nil
    @State private var selectedTemplate: Template? = nil
    @State private var selectedStyle: Style? = nil

    @State private var title = ""
    @State private var preview = ""
    @State private var includePreview = false
    @State private var sendToMe = true
    @State private var newAddresses: [Address] = [.init(address: "")]

    @State private var errorHandler: ErrorHandler = .init()

    @ToolbarContentBuilder
    var toolbarContent: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button("Cancel", systemImage: "xmark") {
                dismiss()
            }
        }

        ToolbarItem(placement: .confirmationAction) {
            Button("Send", systemImage: "paperplane.fill") {
                // Send message

                do {
                    let _ = try buildEmail()

                    dismiss()
                } catch {
                    errorHandler.handle(error)
                }
            }
            .disabled(
                title.isEmpty && newAddresses.allSatisfy({ $0.address.isEmpty })
            )
        }
    }

    func buildEmail() throws -> String {
        guard let template = selectedTemplate else {
            fatalError("Invalid template")
        }

        guard let style = selectedStyle else {
            fatalError("No style selected")
        }

        return template.fill(
            title: title,
            document: document,
            includePreview: includePreview,
            previewText: preview,
            style: style
        )
    }

    var addressSelector: some View {
        Section {
            if !document.addresses.isEmpty {
                Divider()

                AddressList(addresses: $document.addresses)

                Divider()
            }

            AddressEditor(addresses: $newAddresses)
                .frame(minWidth: 0, maxWidth: .infinity)
        }
    }

    var accountMenu: some View {
        AccountPicker(selectedAccount: $selectedAccount)
    }

    var templateMenu: some View {
        TemplateStyleMenu(
            selectedTemplate: $selectedTemplate,
            selectedStyle: $selectedStyle,
            errorHandler: $errorHandler,
            buildEmail: buildEmail
        )
    }

    var body: some View {
        Form {
            accountMenu

            TextField("Subject", text: $title)

            HStack {
                TextField("Preview", text: $preview)
                    .disabled(!includePreview)

                Toggle("Include Preview", isOn: $includePreview).labelsHidden()
                    .toggleStyle(.switch)
            }

            addressSelector

            Divider()

            Toggle("Send to me", isOn: $sendToMe)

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
