//
//  EditTemplateContentsView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftUI

struct EditTemplateContentsView: View {
    @Binding var template: Template

    var body: some View {
        Form {
            TextField("Name", text: $template.name)
            
            LabeledContent("Template contents") {
                TextEditor(text: $template.templateString)
            }
        }
        .padding(.vertical)
    }
}

#Preview {
    EditTemplateContentsView(template: .constant(.plainTemplate))
}
