//
//  LoginScreen.swift
//  FirebaseAuthDemo
//
//  Created by Thomas Shaffer on 4/19/26.
//


import SwiftUI

struct LoginScreen: View {
    @EnvironmentObject var authenticationViewModel: AuthenticationViewModel

    @State private var emailAddress: String = ""
    @State private var password: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Login")
                .font(.largeTitle)
                .bold()

            TextField("Email", text: $emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)

            SecureField("Password", text: $password)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)

            if !authenticationViewModel.authErrorMessage.isEmpty {
                Text(authenticationViewModel.authErrorMessage)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
            }

            Button {
                Task {
                    await authenticationViewModel.signInWithEmail(
                        email: emailAddress,
                        password: password
                    )
                }
            } label: {
                if authenticationViewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                } else {
                    Text("Log In")
                        .frame(maxWidth: .infinity)
                }
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            NavigationLink("Create an Account", destination: SignUpScreen())

            Spacer()
        }
        .padding()
        .navigationTitle("Firebase Auth Demo")
    }
}
