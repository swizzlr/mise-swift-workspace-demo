import Core
import XCTest

final class CoreTests: XCTestCase {
    func testCoreService() {
        let service = CoreService()
        let result = service.process()
        XCTAssertTrue(result.contains("Core processing"))
    }
}
