//
//  StyleEditor.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct StyleEditor: View {
    @Binding var style: Style
    
    private func field(label: String, text: Binding<String>) -> some View {
        HStack {
            Text("<\(label) style=\"").frame(minHeight: 24)

            TextField("{style}", text: text, axis: .vertical).frame(
                minHeight: 24
            )

            Text("\">").frame(minHeight: 24)
        }
    }

    private var editor: some View {
        VStack {
            TextField("Name", text: $style.name)
            
            field(label: "code", text: $style.code)
            
            field(label: "pre", text: $style.pre)
            
            field(label: "blockquote", text: $style.blockquote)
        }
    }
    
    private var preview: some View {
        TemplatePreview(
            template: .constant(.plainTemplate),
            style: $style
        )
    }
    
    var body: some View {
        VStack {
            editor
            
            preview
        }
    }
}

#Preview {
    ScrollView {
        StyleEditor(style: .constant(.default))
    }
}

#Preview("Empty") {
    ScrollView {
        StyleEditor(style: .constant(.none))
    }
}
