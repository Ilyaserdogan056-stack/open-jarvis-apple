import AVFoundation

/// La voix de Jarvis, en français.
final class JarvisVoice {
    static let shared = JarvisVoice()
    private let synth = AVSpeechSynthesizer()

    func dire(_ texte: String) {
        synth.stopSpeaking(at: .immediate)
        let phrase = AVSpeechUtterance(string: texte)
        phrase.voice = AVSpeechSynthesisVoice(language: "fr-FR")
        phrase.rate = 0.48
        synth.speak(phrase)
    }
}
