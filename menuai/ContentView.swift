import SwiftUI
import FoundationModels

private let model = SystemLanguageModel.default

struct GlassCard<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .padding()
            .background(.regularMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.white.opacity(0.2), lineWidth: 1)
            )
    }
}

struct ChatItem: Identifiable {
    let id = UUID()
    let query: String
    let response: String
}

struct ContentView: View {
    
    @AppStorage("instructions", store:Config.sharedDefaults)
    var inst: String = ""
    
    @AppStorage("temp", store:Config.sharedDefaults)
    var temp: Double = 0.7
    
    @AppStorage("maxTokens", store:Config.sharedDefaults)
    var maxTokens: Int = 100
    
    @State
    var errMessage: String = ""
    
    @State
    var chat: [ChatItem] = []
    
    @State
    private var query: String = ""
    
    @State
    var session: LanguageModelSession? = LanguageModelSession()
    
    @State
    var hasSession = false


    @ViewBuilder var body: some View {
        switch model.availability {
        case .unavailable(.deviceNotEligible):
            Text("This device is not eligible to run the Foundation Models. Please check the requirements and try again.")
        case .unavailable(.appleIntelligenceNotEnabled):
            Text("Apple Intelligence is not enabled on this device. Please enable it in the settings and try again.")
        case .unavailable(.modelNotReady):
            Text("The language model is not ready yet. Please wait a moment and try again.")
        case .unavailable(_):
            Text("The language model is unavailable for an unknown reason. Please try again later.")
        case .available:
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(chat) { item in
                            VStack(alignment: .leading, spacing: 8) {
                                Text(item.query)
                                    .font(.headline)

                                
                                GlassCard {
                                    Text(.init(item.response))
                                        .textSelection(.enabled)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                }
                            }.padding()
                    }
                }
            }
        }
        
        Spacer()
        
        GlassCard {
            HStack {
                TextField("Query", text: $query)
                    .textFieldStyle(.roundedBorder)
                Button(action: {
                    Task {
                        let currentQuery = query
                        query = ""
                        
                        do {
                            if(!hasSession) {
                                session = LanguageModelSession(instructions: inst)
                            }
                            hasSession = true
                            let options = GenerationOptions(temperature: $temp.wrappedValue, maximumResponseTokens: $maxTokens.wrappedValue)
                            
                            let result = try await session!.respond(
                                            to: currentQuery,
                                            options: options
                                        ).content
                            
                            chat.append(ChatItem(query: currentQuery, response: result))
                        } catch {
                            chat.append(ChatItem(query: currentQuery, response: "Failed to respond."))
                        }
                    }
                }) {
                    Image(systemName: "paperplane")
                }
                .keyboardShortcut(.return, modifiers: [])
                .buttonStyle(.glassProminent)
                
                Button(action: {
                    hasSession = false
                    chat.removeAll()
                    session = nil
                }) {
                    Image(systemName: "arrow.counterclockwise")
                }
                .buttonStyle(.glass)
            }.padding()
        }.padding()
    }
}

#Preview {
    ContentView()
}
