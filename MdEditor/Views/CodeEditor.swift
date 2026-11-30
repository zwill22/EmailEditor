//
//  CodeEditor.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct CodeEditor: View {
    @Binding var content: String

    var body: some View {
        TextEditor(text: $content)
//            .scrollContentBackground(.hidden)
            .alignmentGuide(.firstTextBaseline) { d in
                d[.top] + 14
            }
    }
}

#Preview {
    CodeEditor(content: .constant(Template.plainTemplate.templateString))
}

