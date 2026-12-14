import Foundation

/// L'économie de l'annuel par rapport à 52 semaines d'hebdomadaire, en pour cent.
/// Calculée à partir des vrais prix de la boutique, pour rester juste dans chaque
/// pays et si les prix changent. Arrondie vers le bas pour ne jamais exagérer.
enum Economie {
    static func pourcentage(annuel: Decimal, hebdo: Decimal) -> Int? {
        guard annuel > 0, hebdo > 0 else { return nil }
        let surUnAn = hebdo * 52
        guard annuel < surUnAn else { return nil }
        var reste = (surUnAn - annuel) / surUnAn * 100
        var arrondi = Decimal()
        NSDecimalRound(&arrondi, &reste, 0, .down)
        let entier = NSDecimalNumber(decimal: arrondi).intValue
        return entier >= 1 ? entier : nil
    }
}
