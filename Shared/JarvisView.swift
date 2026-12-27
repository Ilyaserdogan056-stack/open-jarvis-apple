import SwiftUI

/// L'écran principal de Jarvis : un très gros bouton, des textes courts.
/// Utilisé sur iPhone, iPad, Apple Watch et Apple TV.
struct JarvisView: View {
    @State private var question = ""
    @State private var reponse = "Bonjour ! Je suis Jarvis 🤖"
    @FocusState private var champActif: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("🤖").font(.system(size: 70))
            Text("Open Jarvis").font(.largeTitle).bold()
            Text(reponse)
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            TextField("Écris ici…", text: $question)
                .focused($champActif)
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                .onSubmit { demander() }

            Button("🎤 Parler à Jarvis") { demander() }
                .font(.title2).bold()
                .padding()
                .frame(maxWidth: .infinity)
                .background(.blue, in: RoundedRectangle(cornerRadius: 20))
                .foregroundStyle(.white)

            HStack {
                bouton("🕐 Heure", "quelle heure est-il")
                bouton("😂 Blague", "raconte une blague")
                bouton("📅 Jour", "quel jour sommes-nous")
            }
        }
        .padding()
    }

    private func bouton(_ titre: String, _ phrase: String) -> some View {
        Button(titre) {
            question = phrase
            demander()
        }
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14))
    }

    private func demander() {
        let phrase = question.isEmpty ? "bonjour" : question
        reponse = JarvisBrain.repondre(a: phrase)
        JarvisVoice.shared.dire(reponse)
        question = ""
    }
}
