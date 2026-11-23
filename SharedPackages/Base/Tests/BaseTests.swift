import Base
import XCTest

final class BaseTests: XCTestCase {
    func testBaseComponent() {
        let base = BaseComponent()
        XCTAssertEqual(base.getIdentifier(), "Base")
    }
}
