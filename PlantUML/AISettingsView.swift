import SwiftUI
import AppSecureStorage

struct AISettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var draft: AIObservableService.Settings
    @State private var isKeyHidden = true
    let save: (AIObservableService.Settings) -> Void

    init(settings: AIObservableService.Settings, save: @escaping (AIObservableService.Settings) -> Void) {
        _draft = State(initialValue: settings)
        self.save = save
    }

    var body: some View {
        NavigationStack {
            Form {
                Picker("Provider", selection: $draft.provider) {
                    Text("System").tag(AIObservableService.Provider.system)
                    Text("OpenAI").tag(AIObservableService.Provider.openAI)
                }
                .pickerStyle(.segmented)
                if draft.provider == .system {
                    // The on-device model requires no connection settings.
                    Section {
                            Text("On-device Apple Foundation Model")
                                .font(.title2.weight(.semibold))
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical)
                    }
                } else {
                    Section("Connection") {
                        VStack(alignment: .leading) {
                            Text("Provider URL")
                            TextField("https://api.openai.com/v1", text: $draft.url).accessibilityLabel("Provider URL")
                                .keyboardType(.URL)
                        }
                        HStack {
                            SecureToggleField("API key (optional)", value: $draft.apiKey, hidden: isKeyHidden)
                            HideToggleButton(hidden: $isKeyHidden)
                                .accessibilityLabel(isKeyHidden ? "Show API key" : "Hide API key")
                        }
                    }
                    Section("Models") {
                        VStack(alignment: .leading) {
                            Text("Vision model")
                            TextField("Model name", text: $draft.visionModel).accessibilityLabel("Vision model")
                        }
                        VStack(alignment: .leading) {
                            Text("Thinking model")
                            TextField("Model name", text: $draft.thinkingModel).accessibilityLabel("Thinking model")
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .navigationTitle("AI Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // A custom title keeps the AI symbol leading in the navigation bar.
                ToolbarItem(placement: .principal) {
                    Label("AI Settings", systemImage: "sparkles")
                        .labelStyle(.titleAndIcon)
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)
                }
                ToolbarItemGroup(placement: .topBarTrailing) {
                    //Button("Cancel", systemImage: "xmark") { dismiss() }
                    //    .labelStyle(.iconOnly)
                    Button("Save", systemImage: "checkmark") {
                        save(draft)
                        dismiss()
                    }
                    .labelStyle(.iconOnly)
                    .disabled(!draft.isValid)
                }
            }
        }
    }
}
