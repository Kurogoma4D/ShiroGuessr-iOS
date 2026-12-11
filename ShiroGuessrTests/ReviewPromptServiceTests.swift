import Foundation
import Testing
@testable import ShiroGuessr

@Suite("ReviewPromptService Tests")
struct ReviewPromptServiceTests {

    private func makeDefaults() -> UserDefaults {
        let suiteName = "ReviewPromptServiceTests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        return defaults
    }

    @Test("Requests review only at 4,000 points or more")
    func scoreThreshold() {
        let defaults = makeDefaults()

        #expect(!ReviewPromptService.shouldRequestReview(totalScore: 3999, version: "1.2.1", defaults: defaults))
        #expect(ReviewPromptService.shouldRequestReview(totalScore: 4000, version: "1.2.1", defaults: defaults))
        #expect(ReviewPromptService.shouldRequestReview(totalScore: 5000, version: "1.2.1", defaults: defaults))
    }

    @Test("Requests review once per version")
    func oncePerVersion() {
        let defaults = makeDefaults()

        ReviewPromptService.markRequested(version: "1.2.1", defaults: defaults)

        #expect(!ReviewPromptService.shouldRequestReview(totalScore: 5000, version: "1.2.1", defaults: defaults))
        #expect(ReviewPromptService.shouldRequestReview(totalScore: 5000, version: "1.2.2", defaults: defaults))
    }
}
