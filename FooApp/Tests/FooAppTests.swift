import FooApp
import XCTest

final class FooAppTests: XCTestCase {
    func testApplicationCombinesFeatureAndCore() {
        let result = FooAppController().run()
        XCTAssertTrue(result.contains("Core processing"))
        XCTAssertTrue(result.contains("Foo:"))
    }
}
