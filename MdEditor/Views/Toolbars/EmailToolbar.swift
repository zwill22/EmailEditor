//
//  EmailToolbar.swift
//  MdEditor
//
//  Created by Zack Williams on 08-12-2026.
//

//
//  EmailView.swift
//  MdEditor
//
//  Created by Zack Williams on 26-10-2026.
//

import SwiftData
import SwiftUI

struct EmailToolbar: ToolbarContent {
    @Environment(\.dismiss) private var dismiss
    
    @Binding var document: MarkdownDocument
    @Binding var details: SendDetails

    @State private var errorHandler: ErrorHandler = .init()

    private func sendMessage() {
        do {
            try document.send(using: details)

            dismiss()
        } catch {
            errorHandler.handle(error)
        }

    }

    private var cancelButton: some View {
        Button("Cancel", systemImage: "xmark") {
            dismiss()
        }
    }

    private var sendButton: some View {
        Button("Send", systemImage: "paperplane.fill") {
            sendMessage()
        }
        .disabled(details.emptyFields)
    }

    var body: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            cancelButton
        }

        ToolbarItem(placement: .confirmationAction) {
            sendButton
        }
    }
}
