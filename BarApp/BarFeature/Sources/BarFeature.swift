import Analytics
import Core

public class BarFeatureImpl {
    private let service: CoreService
    private let tracker: AnalyticsTracker

    public init() {
        service = CoreService()
        tracker = AnalyticsTracker()
    }

    public func executeBar() -> String {
        tracker.trackEvent("bar_executed")
        return "Bar: \(service.process())"
    }
}
