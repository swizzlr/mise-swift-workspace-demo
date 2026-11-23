import Core
import Logging

public class AnalyticsTracker {
    private let service: CoreService
    private let logger: Logger
    private var eventCount: Int = 0

    public init() {
        service = CoreService()
        logger = Logger()
    }

    public func trackEvent(_ name: String) {
        eventCount += 1
        logger.log("Event tracked: \(name)")
    }

    public func getEventCount() -> Int {
        eventCount
    }
}
