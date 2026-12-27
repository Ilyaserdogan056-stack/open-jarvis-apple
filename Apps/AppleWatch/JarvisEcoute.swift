import SwiftUI

/// Sur cet appareil, on demande à Jarvis en écrivant ou avec les gros boutons.
@MainActor
final class JarvisEcoute: ObservableObject {
    @Published var enEcoute = false
    @Published var texte = ""

    func basculer() {}
    func arreter() { enEcoute = false }
}
