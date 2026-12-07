//
//  SettingsView.swift
//  MdEditor
//
//  Created by Zack Williams on 10-11-2026.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        TabView {
            Tab("General", systemImage: "gear") {
                GeneralSettings()
            }
           
            Tab("View", systemImage: "magnifyingglass.circle") {
                ViewSettings()
            }
            Tab("Accounts", systemImage: "at.circle") {
                AccountSettings()
            }
            
            Tab("Templates", systemImage: "envelope") {
                TemplateSettings()
            }
            
            Tab("Styles", systemImage: "paintbrush.pointed") {
                StyleSettings()
            }
        }
        .frame(width: 800, height: 400)
        .scenePadding(.vertical)
    }
}

#Preview {
    SettingsView()
        .sampleDataContainer()
}
