//
//  AuthenticationViewModel.swift
//  FirebaseAuthDemo
//
//  Created by Thomas Shaffer on 4/19/26.
//

import Foundation
import Combine
import FirebaseAuth

@MainActor
final class AuthenticationViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var authErrorMessage: String = ""
    @Published var isLoading: Bool = false

    private var authStateListenerHandle: AuthStateDidChangeListenerHandle?

    init() {
        startAuthStateListener()
    }

    deinit {
        if let handle = authStateListenerHandle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }

    func startAuthStateListener() {
        authStateListenerHandle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.currentUser = user
        }
    }

    func signUpWithEmail(email: String, password: String) async {
        authErrorMessage = ""

        guard !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            authErrorMessage = "Please enter an email."
            return
        }

        guard !password.isEmpty else {
            authErrorMessage = "Please enter a password."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
            currentUser = result.user
        } catch {
            authErrorMessage = readableMessage(for: error)
        }
    }

    func signInWithEmail(email: String, password: String) async {
        authErrorMessage = ""

        guard !email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            authErrorMessage = "Please enter an email."
            return
        }

        guard !password.isEmpty else {
            authErrorMessage = "Please enter a password."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            currentUser = result.user
        } catch {
            authErrorMessage = readableMessage(for: error)
        }
    }

    func signOutUser() {
        authErrorMessage = ""

        do {
            try Auth.auth().signOut()
            currentUser = nil
        } catch {
            authErrorMessage = "Unable to sign out right now."
        }
    }

    private func readableMessage(for error: Error) -> String {
        let nsError = error as NSError

        switch nsError.code {
        case AuthErrorCode.invalidEmail.rawValue:
            return "The email address is not valid."
        case AuthErrorCode.emailAlreadyInUse.rawValue:
            return "That email is already being used."
        case AuthErrorCode.userNotFound.rawValue:
            return "No user was found with that email."
        case AuthErrorCode.wrongPassword.rawValue:
            return "The password is incorrect."
        case AuthErrorCode.weakPassword.rawValue:
            return "Password must be at least 6 characters."
        case AuthErrorCode.networkError.rawValue:
            return "Network error. Please try again."
        case AuthErrorCode.operationNotAllowed.rawValue:
            return "Email/password sign-in is not enabled in Firebase."
        default:
            return nsError.localizedDescription
        }
    }
}
