//
//  CommandContent.swift
//  MdEditor
//
//  Created by Zack Williams on 07-12-2026.
//

import SwiftUI

struct CommandContent: Commands {
    var body: some Commands {
        CommandGroup(before: .toolbar) {
            ViewMenu()
        }
    }
}
