//
//  TemplateMenu.swift
//  MdEditor
//
//  Created by Zack Williams on 24-11-2026.
//

import Combine
import SwiftData
import SwiftUI

struct TemplateMenu: View {
    @Environment(\.openWindow) private var openWindow

    @Binding var selectedTemplate: Template?
    @Binding var errorHandler: ErrorHandler

    var buildEmail: () throws -> String

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    @Query(sort: \Template.name, order: .reverse)
    private var templates: [Template]

    func openPreview() {
        do {
            let htmlString = try buildEmail()

            openWindow(id: "htmlPreview", value: htmlString)

        } catch {
            errorHandler.handle(error)
        }
    }

    var previewButton: some View {
        Button {
            openPreview()
        } label: {
            Text("Preview")
        }
    }

    var templatePicker: some View {
        Picker(
            "Template",
            selection: $selectedTemplate
        ) {
            ForEach(templates) { template in
                Text(template.name)
                    .tag(template as Template)
            }
        }
    }

    var body: some View {
        HStack {
            templatePicker
            previewButton
        }
    }
}

private func buildEmail() throws -> String {
    return MarkdownDocument.codeSample.asHtml(style: .defaultStyle)
}

#Preview {
    TemplateMenu(
        selectedTemplate: .constant(.plainTemplate),
        errorHandler: .constant(.init()),
        buildEmail: buildEmail
    )
    .sampleDataContainer()
}
