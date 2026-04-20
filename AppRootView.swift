//
//  AppRootView.swift
//  FirebaseAuthDemo
//
//  Created by Thomas Shaffer on 4/19/26.
//

import SwiftUI

struct AppRootView: View {
    @StateObject private var authenticationViewModel = AuthenticationViewModel()

    var body: some View {
        Group {
            if authenticationViewModel.currentUser != nil {
                HomeScreen()
                    .environmentObject(authenticationViewModel)
            } else {
                NavigationStack {
                    LoginScreen()
                }
                .environmentObject(authenticationViewModel)
            }
        }
    }
}
