//
//  KeyChainSwiftView.swift
//  SwiftSPMsAndSDKs
//
//  Created by Sameer  on 11/08/25.
//

import SwiftUI
import KeychainSwift

final class KeychainManager {
    let keychain: KeychainSwift
    
    init() {
        let keychain = KeychainSwift()
        keychain.synchronizable = true
        self.keychain = keychain
    }
}

struct KeyChainSwiftView: View {
    
    @State private var username: String = ""
    let keychain = KeychainManager().keychain
    
    var body: some View {
        Button {
            let newUsername = "SameerN"
            keychain.synchronizable = true
            keychain.set(newUsername, forKey: "user_name")
            // withAccess: .accessibleWhenUnlocked
            username = newUsername
            
//            keychain.delete("user_name")
//            keychain.clear()
            
        } label: {
            Text(username.isEmpty ? "No username" : username)
        }
        .onAppear {
            username = keychain.get("user_name") ?? ""
        }

    }
}

#Preview {
    KeyChainSwiftView()
}
