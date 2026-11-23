import FooFeature
import XCTest

final class FooFeatureTests: XCTestCase {
    func testFooFeature() {
        let foo = FooFeatureImpl()
        let result = foo.executeFoo()
        XCTAssertTrue(result.contains("Foo:"))
    }
}
