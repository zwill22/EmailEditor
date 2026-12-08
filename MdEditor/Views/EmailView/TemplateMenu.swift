//
//  TemplateMenu.swift
//  MdEditor
//
//  Created by Zack Williams on 24-11-2026.
//

import Combine
import SwiftData
import SwiftUI

struct TemplateStyleMenu: View {
    @Environment(\.openWindow) private var openWindow

    @Binding var selectedTemplate: Template?
    @Binding var selectedStyle: Style?
    @Binding var errorHandler: ErrorHandler

    @Query(sort: \Template.name, order: .reverse)
    private var templates: [Template]

    @Query(sort: \Style.name, order: .reverse)
    private var styles: [Style]

    var buildEmail: () throws -> String

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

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
        .disabled(selectedStyle == nil || selectedTemplate == nil)
    }

    var templatePicker: some View {
        Picker(
            "Template",
            selection: $selectedTemplate
        ) {
            ForEach(templates) { template in
                Text(template.name)
                    .tag(template as Template)
                    .frame(minWidth: 80, alignment: .leading)
            }
        }
    }

    var stylePicker: some View {
        Picker(
            "Style",
            selection: $selectedStyle
        ) {
            ForEach(styles) { style in
                Text(style.name)
                    .tag(style as Style)
                    .frame(minWidth: 80, alignment: .leading)
            }
        }
    }

    var body: some View {
        Group {
            templatePicker

            HStack {
                stylePicker
                
                previewButton
            }
        }
    }
}

private func buildEmail() throws -> String {
    return MarkdownDocument.codeSample.asHtml(style: .default)
}

#Preview {
    TemplateStyleMenu(
        selectedTemplate: .constant(.plainTemplate),
        selectedStyle: .constant(.default),
        errorHandler: .constant(.init()),
        buildEmail: buildEmail
    )
    .sampleDataContainer()
}
