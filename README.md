# MenuAI

**MenuAI** is a native and privacy-focused macOS utility that brings **Apple Intelligence** directly to your menu bar. Built with SwiftUI and the native `FoundationModels` framework, it allows you to interact with Apple's on-device large language models (LLMs) through a sleek, glassmorphic interface.

## 🚀 Features

* **Menu Bar Integration**: Quick access to AI from anywhere on your Mac without cluttering your Dock.
* **On-Device Processing**: Leverages Apple’s local Foundation Models for maximum privacy and offline capability.
* **Customizable Parameters**: Fine-tune the AI's behavior via Temperature and Max Token settings.
* **System Instructions**: Set persistent personas or rules for how the AI should respond.
* **Glassmorphic UI**: A modern design that blends seamlessly with macOS using `regularMaterial` and custom card styles.
* **Session Management**: Easily reset conversations to clear context and apply new system instructions.

## 🛠 Prerequisites

Since MenuAI utilizes the native Apple Foundation Models, it requires:
* **macOS 26.0+** (Tahoe) or newer.
* **Apple Intelligence Eligible Device** (M-series Silicon or newer).
* **Apple Intelligence Enabled** in System Settings.

## Setup & Installation

### 1. Installation
1.  **Clone the Repository**:
    ```bash
    git clone https://github.com/systemsoftware/menuai.git
    ```
2.  **Open in Xcode**: Launch Xcode and open the `menuai.xcodeproj` file.

### 2. Build Configuration
1.  In the **Project Navigator**, select the blue **menuai** project icon.
2.  Go to the **Signing & Capabilities** tab.
3.  Select your **Development Team** and ensure the **Bundle Identifier** is unique.

### 3. Running the App
1.  Press **⌘R** or click the **Play** button in Xcode to build and run the application.
2.  The app will launch as an accessory (menu bar) utility.
3.  Locate the **sparkles** icon in your macOS menu bar to begin.

### 4. Initial Configuration
Upon first launch, it is recommended to:
1.  Click the menu bar icon and select **Settings**.
2.  Enter your preferred **System Instructions** (e.g., "You are a concise programming assistant").
3.  Adjust the **Temperature** and **Max Tokens** to fit your typical use case.

## 📂 Project Structure

* **`menuaiApp.swift`**: The application entry point. It configures the app as an accessory (menu bar focused) and defines the `MenuBarExtra` and Window scenes.
* **`ContentView.swift`**: The primary chat interface. It handles message history, UI rendering for the "Glass Cards," and interaction with `LanguageModelSession`.
* **`SettingsView.swift`**: A dedicated panel for managing `@AppStorage` values like system prompts and generation hyperparameters.

## ⚙️ Configuration

You can customize the model's behavior in the **Settings** window:

| Setting | Description |
| :--- | :--- |
| **Instructions** | The "System Prompt" that defines the AI's persona (e.g., "You are a helpful coding assistant"). |
| **Temperature** | Controls randomness. Lower values (0.2) are more deterministic; higher values (0.8+) are more creative. |
| **Max Tokens** | Limits the length of the AI's response to keep interactions brief and efficient. |

## 🖥 Usage

1.  **Launch**: Open MenuAI. You will see a sparkle icon (`sparkles.2`) in your macOS Menu Bar.
2.  **Open Chat**: Click the menu bar icon and select **Open** to bring up the main chat window.
3.  **Interact**: Type your query into the bottom text field and press `Return`.
4.  **Reset**: Use the "Reload" icon to clear the current session and apply any updated System Instructions.
5.  **Status Checks**: The app automatically detects if your device is eligible or if Apple Intelligence needs to be enabled, providing helpful feedback if the model is unavailable.

## 🛡 Privacy

MenuAI is a wrapper for Apple's local `SystemLanguageModel`. No data is sent to external servers by this application; all inferences are performed locally on your device's Neural Engine.
