import Analytics
import XCTest

final class AnalyticsTests: XCTestCase {
    func testAnalyticsTracker() {
        let tracker = AnalyticsTracker()
        tracker.trackEvent("user_action")
        XCTAssertEqual(tracker.getEventCount(), 1)
    }
}
