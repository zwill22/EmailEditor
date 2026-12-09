//
//  Editor.swift
//  MdEditor
//
//  Created by Zack Williams on 26-10-2026.
//

import SwiftUI

struct Editor: View {
    @AppStorage("zoom") private var zoom: Int = 120
    
    @Binding var content: String
    
    private var factor: CGFloat {
        return CGFloat(Double(zoom) / 100.0)
    }
    
    private var font: Font {
        let f = Font.body
        
        return f.scaled(by: factor)
    }

    var body: some View {
            TextEditor(text: $content)
                .multilineTextAlignment(.leading)
                .scrollContentBackground(.hidden)
                .foregroundColor(.primary)
                .background(Color.clear)
                .font(font)
                .frame(maxHeight: .infinity)
                .padding()
    }
}

#Preview {
    Editor(content: .constant(MarkdownDocument.sample.content))
}
