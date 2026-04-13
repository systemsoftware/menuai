import SwiftUI

struct SettingsView: View {
    
    @AppStorage("instructions", store:Config.sharedDefaults)
    var inst: String = ""
    
    @AppStorage("temp", store:Config.sharedDefaults)
    var temp: Double = 0.7
    
    @AppStorage("maxTokens", store:Config.sharedDefaults)
    var maxTokens: Int = 100
    
    var body: some View {
            VStack {
                VStack{
                    Text("Instructions (requires reloading chat)")
                    TextField("Instructions", text: $inst)
                        .textFieldStyle(.roundedBorder)
                }.padding()
                HStack{
                    VStack{
                        Text("Temperature")
                        TextField("Temperature", value: $temp, format: .number)
                            .textFieldStyle(.roundedBorder)
                    }
                    VStack{
                        Text("Max Tokens")
                        TextField("Max Tokens", value: $maxTokens, format: .number)
                            .textFieldStyle(.roundedBorder)
                    }
                }.padding()
            }.frame(width: 500, height: 300)
    }
}
