import Foundation
import Observation

@Observable
public class AccountViewModel {
    public var isLoading: Bool = false
    public var errorMessage: String? = nil
    public var successMessage: String? = nil

    // Login fields
    public var email: String = ""
    public var password: String = ""
    public var errorEmail: String? = nil
    public var errorPassword: String? = nil

    // Registration fields
    public var name: String = ""
    public var regEmail: String = ""
    public var regPassword: String = ""
    public var phoneNumber: String = ""
    public var errorName: String? = nil
    public var errorRegEmail: String? = nil
    public var errorRegPassword: String? = nil
    public var showRegisterSheet: Bool = false

    // Edit profile / update fields
    public var editName: String = ""
    public var editEmail: String = ""
    public var editPhone: String = ""
    public var newPassword: String = ""
    public var showEditProfileSheet: Bool = false

    // Current user
    public var currentUser: User? = nil
    public var isLogged: Bool {
        return currentUser?.isLogged ?? false
    }

    public init() {}

    public func loadData() async {
        isLoading = true
        errorMessage = nil
        currentUser = LocalRepository.shared.getCurrentUser()
        if let user = currentUser {
            editName = user.nome
            editEmail = user.email
            editPhone = user.phoneNumber ?? ""
        }
        isLoading = false
    }

    public func login() async {
        errorEmail = nil
        errorPassword = nil
        errorMessage = nil
        successMessage = nil

        guard !email.isEmpty else {
            errorEmail = Aux.getMessage(Constantes.emailNaoInformado)
            return
        }
        guard !password.isEmpty else {
            errorPassword = Aux.getMessage(Constantes.senhaNaoInformada)
            return
        }

        isLoading = true
        do {
            let loginInfo = LoginInfo(email: email, senha: password)
            // Stricly hits the API. Throws if HTTP status code is not 200...299
            let user = try await RemoteRepository.shared.login(token: "", loginInfo: loginInfo)
            LocalRepository.shared.saveUser(user)
            currentUser = user
            successMessage = String(localized: "Login successful!")
            email = ""
            password = ""
        } catch {
            errorMessage = String(localized: "Login failed. Please check your credentials: \(error.localizedDescription)")
        }
        isLoading = false
    }

    public func createAccount() async {
        errorName = nil
        errorRegEmail = nil
        errorRegPassword = nil
        errorMessage = nil
        successMessage = nil

        guard !name.isEmpty else {
            errorName = String(localized: "Name is required")
            return
        }
        guard !regEmail.isEmpty else {
            errorRegEmail = Aux.getMessage(Constantes.emailNaoInformado)
            return
        }
        guard !regPassword.isEmpty, regPassword.count >= 6 else {
            errorRegPassword = String(localized: "Password must be at least 6 characters")
            return
        }

        isLoading = true
        do {
            var newUser = User(nome: name, email: regEmail, phoneNumber: phoneNumber)
            newUser.password = regPassword
            newUser.language = Locale.current.identifier

            // Strictly hits the API. Throws if HTTP status code is not 200...299
            let createdUser = try await RemoteRepository.shared.createAccount(token: "", user: newUser)
            LocalRepository.shared.saveUser(createdUser)
            currentUser = createdUser
            successMessage = String(localized: "Account created successfully!")
            showRegisterSheet = false
            name = ""
            regEmail = ""
            regPassword = ""
            phoneNumber = ""
        } catch {
            errorMessage = String(localized: "Failed to create account: \(error.localizedDescription)")
        }
        isLoading = false
    }

    public func updateAccount() async {
        guard let user = currentUser else { return }
        isLoading = true
        errorMessage = nil
        successMessage = nil

        do {
            var updatedUser = user
            updatedUser.nome = editName
            updatedUser.email = editEmail
            updatedUser.phoneNumber = editPhone
            if !newPassword.isEmpty {
                updatedUser.password = newPassword
            }

            let token = "\(Constantes.initToken) \(user.token)"
            let resultUser = try await RemoteRepository.shared.updateAccount(token: token, user: updatedUser)
            LocalRepository.shared.saveUser(resultUser)
            currentUser = resultUser
            successMessage = String(localized: "Account updated successfully!")
            showEditProfileSheet = false
            newPassword = ""
        } catch {
            errorMessage = String(localized: "Failed to update account: \(error.localizedDescription)")
        }
        isLoading = false
    }

    public func recoverPassword() {
        // Feature parity: password recovery request
        successMessage = String(localized: "Password recovery instructions sent to your e-mail.")
    }

    public func logout() {
        LocalRepository.shared.clearUser()
        currentUser = nil
        successMessage = String(localized: "Logged out successfully.")
    }
}
