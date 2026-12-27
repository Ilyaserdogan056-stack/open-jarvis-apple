import Foundation

/// Le cerveau de Jarvis : il comprend des phrases simples en français.
/// Partagé par iPhone, iPad, Apple Watch et Apple TV.
struct JarvisBrain {
    static let blagues = [
        "Pourquoi les plongeurs plongent-ils toujours en arrière ? Parce que sinon, ils tombent dans le bateau !",
        "Que dit un escargot quand il croise une limace ? Regarde, un nudiste !",
        "Pourquoi les poissons n'aiment pas l'ordinateur ? À cause de la souris !"
    ]

    static func repondre(a phrase: String) -> String {
        let p = phrase.lowercased()
        let maintenant = Date()
        let heure = DateFormatter()
        heure.locale = Locale(identifier: "fr_FR")
        heure.dateFormat = "HH 'heures' mm"
        let jour = DateFormatter()
        jour.locale = Locale(identifier: "fr_FR")
        jour.dateFormat = "EEEE d MMMM yyyy"

        if p.contains("heure") { return "Il est \(heure.string(from: maintenant))." }
        if p.contains("jour") || p.contains("date") { return "Nous sommes le \(jour.string(from: maintenant))." }
        if p.contains("blague") { return blagues.randomElement() ?? blagues[0] }
        if p.contains("bonjour") || p.contains("salut") { return "Bonjour ! Je suis Jarvis. Dis-moi ce que tu veux." }
        if p.contains("merci") { return "Avec plaisir !" }
        if let calcul = calculer(p) { return calcul }
        return "Je n'ai pas compris. Essaie : quelle heure est-il, raconte une blague, ou 5 plus 3."
    }

    /// Petits calculs parlés : « 5 plus 3 », « 4 fois 2 », « 9 moins 1 ».
    static func calculer(_ p: String) -> String? {
        let mots = p.split(separator: " ").map(String.init)
        let nombres = mots.compactMap { Double($0) }
        guard nombres.count >= 2 else { return nil }
        let a = nombres[0], b = nombres[1]
        let resultat: Double
        if p.contains("plus") { resultat = a + b }
        else if p.contains("moins") { resultat = a - b }
        else if p.contains("fois") { resultat = a * b }
        else if p.contains("divisé") && b != 0 { resultat = a / b }
        else { return nil }
        let texte = resultat == resultat.rounded() ? String(Int(resultat)) : String(resultat)
        return "Ça fait \(texte)."
    }
}
