//
//  HomeScreen.swift
//  FirebaseAuthDemo
//
//  Created by Thomas Shaffer on 4/19/26.
//

import SwiftUI
import FirebaseAuth

struct HomeScreen: View {
    @EnvironmentObject var authenticationViewModel: AuthenticationViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Home Screen")
                    .font(.largeTitle)
                    .bold()

                if let email = authenticationViewModel.currentUser?.email {
                    Text("Logged in as: \(email)")
                        .foregroundColor(.secondary)
                }

                Text("You are successfully authenticated with Firebase.")
                    .multilineTextAlignment(.center)

                Button("Log Out") {
                    authenticationViewModel.signOutUser()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(10)

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
        }
    }
}
