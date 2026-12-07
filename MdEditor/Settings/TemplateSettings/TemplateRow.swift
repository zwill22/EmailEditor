//
//  TemplateRow.swift
//  MdEditor
//
//  Created by Zack Williams on 30-11-2026.
//

import SwiftUI

struct TemplateIcon: View {
    var height: CGFloat = 48

    var image: some View {
        Image(systemName: "envelope")
    }

    var body: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(
                .secondary
            )
            .frame(width: 48, height: height)
            .overlay {
                image
                    .font(.largeTitle)
            }
    }
}

struct TemplateRow: View {
    var template: Template

    var body: some View {
        HStack {
            TemplateIcon()

            Text(template.name).font(.title2)
            
            Spacer()
        }
    }
}

#Preview {
    TemplateRow(template: .plainTemplate)
}
