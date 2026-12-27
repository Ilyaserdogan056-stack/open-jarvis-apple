import AVFoundation
import Speech
import SwiftUI

/// Écoute dans l'application, sur iPhone et iPad.
/// Appuie sur le gros bouton, parle en français, appuie encore : Jarvis répond.
@MainActor
final class JarvisEcoute: ObservableObject {
    @Published var enEcoute = false
    @Published var texte = ""

    private let moteur = AVAudioEngine()
    private let reconnaisseur = SFSpeechRecognizer(locale: Locale(identifier: "fr-FR"))
    private var requete: SFSpeechAudioBufferRecognitionRequest?
    private var tache: SFSpeechRecognitionTask?

    func basculer() {
        if enEcoute { arreter() } else { demarrer() }
    }

    private func demarrer() {
        SFSpeechRecognizer.requestAuthorization { [weak self] statut in
            guard statut == .authorized else { return }
            Task { @MainActor in self?.commencer() }
        }
    }

    private func commencer() {
        guard let reconnaisseur, reconnaisseur.isAvailable else { return }
        texte = ""
        let session = AVAudioSession.sharedInstance()
        try? session.setCategory(.playAndRecord, mode: .measurement, options: .duckOthers)
        try? session.setActive(true, options: .notifyOthersOnDeactivation)

        let requete = SFSpeechAudioBufferRecognitionRequest()
        requete.shouldReportPartialResults = true
        self.requete = requete

        let entree = moteur.inputNode
        let format = entree.outputFormat(forBus: 0)
        entree.installTap(onBus: 0, bufferSize: 1024, format: format) { tampon, _ in
            requete.append(tampon)
        }
        moteur.prepare()
        try? moteur.start()
        enEcoute = true

        tache = reconnaisseur.recognitionTask(with: requete) { [weak self] resultat, erreur in
            Task { @MainActor in
                if let resultat {
                    self?.texte = resultat.bestTranscription.formattedString
                }
                if erreur != nil || (resultat?.isFinal ?? false) {
                    self?.arreter()
                }
            }
        }
    }

    func arreter() {
        moteur.stop()
        moteur.inputNode.removeTap(onBus: 0)
        requete?.endAudio()
        tache?.cancel()
        requete = nil
        tache = nil
        enEcoute = false
        try? AVAudioSession.sharedInstance().setActive(false, options: .notifyOthersOnDeactivation)
    }
}
