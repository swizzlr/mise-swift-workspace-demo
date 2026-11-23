import Analytics
import Core
import Networking

public class FooFeatureImpl {
    private let client: NetworkClient
    private let tracker: AnalyticsTracker

    public init() {
        client = NetworkClient()
        tracker = AnalyticsTracker()
    }

    public func executeFoo() -> String {
        tracker.trackEvent("foo_executed")
        return "Foo: \(client.fetch())"
    }
}
