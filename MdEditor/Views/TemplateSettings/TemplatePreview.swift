//
//  TemplatePreview.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct TemplatePreview: View {
    @Binding var template: Template
    @Binding var style: Style

    var body: some View {
        HTMLView(
            html: template.fill(
                title: "",
                document: .example,
                includePreview: false,
                previewText: "",
                style: style
            )
        )
        .id(template.id)
        .border(.background)
        .cornerRadius(12)
    }

}

#Preview {
    TemplatePreview(
        template: .constant(.plainTemplate),
        style: .constant(.default)
    )
}
