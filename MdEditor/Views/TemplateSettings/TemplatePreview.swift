//
//  TemplatePreview.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct TemplatePreview: View {
    @Binding var template: Template

    var body: some View {

        HTMLView(
            html: template.fill(
                title: "Title",
                document: .example,
                includePreview: false,
                previewText: ""
            )
        )
        .id(template.id)
        .border(.background)
        .cornerRadius(12)
    }

}

#Preview {
    TemplatePreview(template: .constant(.plainTemplate))
}
