import SwiftUI

enum AppCurrency: String, CaseIterable, Identifiable {
    case eur = "EUR"
    case usd = "USD"
    case rub = "RUB"
    case gbp = "GBP"
    
    var id: String { rawValue }
    
    var symbol: String {
        switch self {
        case .eur: "€"
        case .usd: "$"
        case .rub: "₽"
        case .gbp: "£"
        }
    }
    
    var localeCode: String {
        switch self {
        case .eur: "eu_EU"
        case .usd: "en_US"
        case .rub: "ru_RU"
        case .gbp: "en_GB"
        }
    }
}

struct AppSettings {
    @AppStorage("selected_currency") static var selectedCurrency: String = AppCurrency.eur.rawValue
}
