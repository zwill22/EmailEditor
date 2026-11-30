//
//  StyleEditor.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct StyleEditor: View {
    @Binding var style: Style
    
    var body: some View {
        Text("Style Editor")
    }
}

#Preview {
    StyleEditor(style: .constant(.defaultStyle))
}
