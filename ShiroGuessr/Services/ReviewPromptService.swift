import Foundation

/// Decides when to ask for an App Store review
enum ReviewPromptService {
    static let scoreThreshold = 4000

    private static let lastRequestedVersionKey = "lastReviewRequestedVersion"

    static var currentVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? ""
    }

    /// True when the score qualifies and no request has been made on this app version
    static func shouldRequestReview(
        totalScore: Int,
        version: String = currentVersion,
        defaults: UserDefaults = .standard
    ) -> Bool {
        totalScore >= scoreThreshold && defaults.string(forKey: lastRequestedVersionKey) != version
    }

    static func markRequested(version: String = currentVersion, defaults: UserDefaults = .standard) {
        defaults.set(version, forKey: lastRequestedVersionKey)
    }
}
