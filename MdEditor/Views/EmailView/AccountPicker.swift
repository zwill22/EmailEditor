//
//  AccountPicker.swift
//  MdEditor
//
//  Created by Zack Williams on 24-11-2026.
//

import SwiftData
import SwiftUI

struct AccountPicker: View {
    @Query private var credentials: [EmailCredentials]

    @Binding var selectedAccount: EmailCredentials?

    @State private var errorHandler: ErrorHandler = .init()

    @State private var showNewAccountMenu = false

    var accountPicker: some View {
        Picker("Email account", selection: $selectedAccount) {
            ForEach(credentials) { account in
                Text(
                    "\(account.name) - \(account.emailAddress.address)"
                )
                .tag(account as EmailCredentials)
                .frame(minWidth: 260, alignment: .leading)
            }
            
            if credentials.isEmpty && selectedAccount == nil {
                Text("").frame(minWidth: 260)
            }
        }
    }

    private var addAccountButton: some View {
        Button {
            self.showNewAccountMenu = true
        } label: {
            Image(systemName: "plus.circle.fill")
        }
        .sheet(isPresented: $showNewAccountMenu) {
            self.showNewAccountMenu = false
        } content: {
            NewAccountView().padding()
        }

    }

    var body: some View {
        HStack {
            accountPicker
            addAccountButton
        }
    }
}

#Preview {
    AccountPicker(selectedAccount: .constant(nil))
        .sampleDataContainer()
}
