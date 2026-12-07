//
//  Editor.swift
//  MdEditor
//
//  Created by Zack Williams on 26-10-2026.
//

import SwiftUI

struct Editor: View {
    @Binding var content: String

    var body: some View {
        ZoomView {
            TextEditor(text: $content)
                .multilineTextAlignment(.leading)
                .scrollContentBackground(.hidden)
                .foregroundColor(.primary)
                .background(Color.clear)
                .font(.default)
                .frame(maxHeight: .infinity)
                .padding()
        }
    }
}

#Preview {
    Editor(content: .constant(MarkdownDocument.sample.content))
}
