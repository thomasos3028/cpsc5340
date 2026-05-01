//
//  AppRootView.swift
//  FitLog
//
//  Created by Thomas Shaffer on 5/1/26.
//

import SwiftUI

struct AppRootView: View {
    @StateObject private var authViewModel = AuthViewModel()

    var body: some View {
        Group {
            if authViewModel.user != nil {
                HomeView()
                    .environmentObject(authViewModel)
            } else {
                NavigationStack {
                    LoginView()
                }
                .environmentObject(authViewModel)
            }
        }
    }
}
