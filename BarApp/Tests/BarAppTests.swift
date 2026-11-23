import BarApp
import XCTest

final class BarAppTests: XCTestCase {
    func testApplicationCombinesFeatureAndCore() {
        let result = BarAppController().run()
        XCTAssertTrue(result.contains("Core processing"))
        XCTAssertTrue(result.contains("Bar:"))
    }
}
