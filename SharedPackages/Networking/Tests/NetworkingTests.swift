import Networking
import XCTest

final class NetworkingTests: XCTestCase {
    func testNetworkClient() {
        let client = NetworkClient()
        let result = client.fetch()
        XCTAssertTrue(result.contains("Core processing"))
    }
}
