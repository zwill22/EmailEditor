//
//  StyleListView.swift
//  MdEditor
//
//  Created by Zack Williams on 03-12-2026.
//

import SwiftData
import SwiftUI

struct StyleListView: View {
    @Query private var styles: [Style]
    
    @Binding var selection: Style?

    var body: some View {
        List(styles, id: \.self, selection: $selection) {
            template in

            Text("Style name")
        }
    }
}

#Preview {
    StyleListView(
        selection: .constant(nil)
    )
    .sampleDataContainer()
}
