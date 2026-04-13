import Foundation

enum Config {
    static let appGroupIdentifier = "group.com.bryce.menuai"
    static let sharedDefaults = UserDefaults(suiteName: appGroupIdentifier)
}
