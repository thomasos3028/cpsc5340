//
//  SignUpScreen.swift
//  FirebaseAuthDemo
//
//  Created by Thomas Shaffer on 4/19/26.
//

import SwiftUI

struct SignUpScreen: View {
    @EnvironmentObject var authenticationViewModel: AuthenticationViewModel

    @State private var emailAddress: String = ""
    @State private var password: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Sign Up")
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
                    await authenticationViewModel.signUpWithEmail(
                        email: emailAddress,
                        password: password
                    )
                }
            } label: {
                if authenticationViewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                } else {
                    Text("Create Account")
                        .frame(maxWidth: .infinity)
                }
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(10)

            Spacer()
        }
        .padding()
        .navigationTitle("Sign Up")
    }
}
