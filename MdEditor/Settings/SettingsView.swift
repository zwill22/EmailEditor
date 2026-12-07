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
                GeneralSettingsView()
            }
           
            Tab("View", systemImage: "magnifyingglass.circle") {
                ViewSettingsView()
            }
            Tab("Accounts", systemImage: "at.circle") {
                AccountSettingsView()
            }
            
            Tab("Templates", systemImage: "envelope") {
                TemplateSettingsView()
            }
            
            Tab("Styles", systemImage: "paintbrush.pointed") {
                StyleSettingsView()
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
