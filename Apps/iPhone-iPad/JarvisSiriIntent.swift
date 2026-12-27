import AppIntents

/// Jarvis répond via Siri, sans ouvrir l'application.
/// Exemple : « Dis Siri, demande à Jarvis quelle heure est-il »
struct DemanderAJarvisIntent: AppIntent {
    static var title: LocalizedStringResource = "Demander à Jarvis"
    static var description = IntentDescription("Jarvis répond en français, même si l'application est fermée.")
    static var openAppWhenRun: Bool = false

    @Parameter(title: "Question")
    var question: String

    func perform() async throws -> some IntentResult & ProvidesDialog {
        let reponse = JarvisBrain.repondre(a: question)
        return .result(dialog: IntentDialog(stringLiteral: reponse))
    }
}

struct JarvisRaccourcis: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: DemanderAJarvisIntent(),
            phrases: [
                "Demande à \(.applicationName)",
                "Parle à \(.applicationName)"
            ],
            shortTitle: "Demander à Jarvis",
            systemImageName: "mic.fill"
        )
    }
}
