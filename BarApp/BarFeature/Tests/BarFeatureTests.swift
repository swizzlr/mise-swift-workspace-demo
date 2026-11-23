import BarFeature
import XCTest

final class BarFeatureTests: XCTestCase {
    func testBarFeature() {
        let bar = BarFeatureImpl()
        let result = bar.executeBar()
        XCTAssertTrue(result.contains("Bar:"))
    }
}
