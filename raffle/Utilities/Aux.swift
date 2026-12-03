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
        switch key {
        case Constantes.emailInvalido:
            return "Invalid e-mail address."
        case Constantes.emailJaCadastrado, Constantes.emailJaUtilizado:
            return "This e-mail is already registered."
        case Constantes.emailNaoInformado:
            return "E-mail not provided."
        case Constantes.senhaNaoInformada:
            return "Password not provided."
        case Constantes.emailNaoCadastrado:
            return "E-mail not found."
        case Constantes.usuarioBloqueado:
            return "User is blocked."
        case Constantes.senhaInvalida:
            return "Invalid password."
        case Constantes.erroLogin:
            return "Login error. Please check your credentials."
        case Constantes.ticketsJaReservados:
            return "Some tickets are already reserved."
        case Constantes.numeroJaCancelado:
            return "Ticket number already canceled."
        case Constantes.unknownHostException:
            return "Network error. Please check your internet connection."
        case Constantes.emailObrigatorioMp:
            return "E-mail is required for payment."
        case Constantes.erroAoCriarPagamento:
            return "Error creating payment."
        case Constantes.ticketsReservadosOnline:
            return "Tickets reserved online."
        case Constantes.campanhaOnlineComTicketsReservados:
            return "Online raffle with reserved tickets cannot be modified."
        case Constantes.ticketsComPagamentoPending:
            return "Tickets with pending payment."
        case Constantes.campanhaNaoEncontrada:
            return "Raffle not found."
        case Constantes.ticketsNaoAutorizados:
            return "Unauthorized tickets."
        default:
            return key.isEmpty ? "An unexpected error occurred." : key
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
