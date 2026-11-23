import Logging
import XCTest

final class LoggingTests: XCTestCase {
    func testLogger() {
        let logger = Logger()
        logger.log("test message")
        let logs = logger.getLogs()
        XCTAssertEqual(logs.count, 1)
        XCTAssertTrue(logs[0].contains("test message"))
    }
}
