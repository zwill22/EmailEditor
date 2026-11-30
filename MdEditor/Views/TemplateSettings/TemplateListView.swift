//
//  TemplateListView.swift
//  MdEditor
//
//  Created by Zack Williams on 25-11-2026.
//

import SwiftData
import SwiftUI

struct TemplateListView: View {
    @Query private var templates: [Template]
    
    @Binding var selection: Template?

    var body: some View {
        List(templates, id: \.self, selection: $selection) {
            template in

            TemplateRow(template: template)
        }
    }
}

#Preview {
    TemplateListView(
        selection: .constant(nil)
    )
    .sampleDataContainer()
}
