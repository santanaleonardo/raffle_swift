import Foundation
import UIKit

public struct Aux {
    public static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format: "SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }

    public static func formatNow(includeTime: Bool = true) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = includeTime ? Constantes.formatoData : "dd/MM/yyyy"
        return formatter.string(from: Date())
    }

    public static func isEmulator() -> Bool {
        #if targetEnvironment(simulator)
        return true
        #else
        return false
        #endif
    }

    public static func getMessage(_ key: String) -> String {
        let localized = String(localized: String.LocalizationValue(key))
        if localized != key {
            return localized
        }
        switch key {
        case Constantes.emailInvalido:
            return String(localized: "Invalid e-mail address.")
        case Constantes.emailJaCadastrado, Constantes.emailJaUtilizado:
            return String(localized: "This e-mail is already registered.")
        case Constantes.emailNaoInformado:
            return String(localized: "E-mail not provided.")
        case Constantes.senhaNaoInformada:
            return String(localized: "Password not provided.")
        case Constantes.emailNaoCadastrado:
            return String(localized: "E-mail not found.")
        case Constantes.usuarioBloqueado:
            return String(localized: "User is blocked.")
        case Constantes.senhaInvalida:
            return String(localized: "Invalid password.")
        case Constantes.erroLogin:
            return String(localized: "Login error. Please check your credentials.")
        case Constantes.ticketsJaReservados:
            return String(localized: "Some tickets are already reserved.")
        case Constantes.numeroJaCancelado:
            return String(localized: "Ticket number already canceled.")
        case Constantes.unknownHostException:
            return String(localized: "Network error. Please check your internet connection.")
        case Constantes.emailObrigatorioMp:
            return String(localized: "E-mail is required for payment.")
        case Constantes.erroAoCriarPagamento:
            return String(localized: "Error creating payment.")
        case Constantes.ticketsReservadosOnline:
            return String(localized: "Tickets reserved online.")
        case Constantes.campanhaOnlineComTicketsReservados:
            return String(localized: "Online raffle with reserved tickets cannot be modified.")
        case Constantes.ticketsComPagamentoPending:
            return String(localized: "Tickets with pending payment.")
        case Constantes.campanhaNaoEncontrada:
            return String(localized: "Raffle not found.")
        case Constantes.ticketsNaoAutorizados:
            return String(localized: "Unauthorized tickets.")
        default:
            return key.isEmpty ? String(localized: "An unexpected error occurred.") : key
        }
    }

    public static func getStringPreference(_ key: String, defaultValue: String = "") -> String {
        return UserDefaults.standard.string(forKey: key) ?? defaultValue
    }

    public static func saveStringPreference(_ key: String, value: String) {
        UserDefaults.standard.set(value, forKey: key)
    }

    public static func getBoolPreference(_ key: String, defaultValue: Bool = false) -> Bool {
        if UserDefaults.standard.object(forKey: key) == nil {
            return defaultValue
        }
        return UserDefaults.standard.bool(forKey: key)
    }

    public static func saveBoolPreference(_ key: String, value: Bool) {
        UserDefaults.standard.set(value, forKey: key)
    }

    public static func saveLog(_ message: String) {
        print("[RaffleLog] \(message)")
    }
}
