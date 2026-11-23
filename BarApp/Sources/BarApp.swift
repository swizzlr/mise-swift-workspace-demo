import BarFeature
import Core

public final class BarAppController {
    private let core = CoreService()
    private let feature = BarFeatureImpl()

    public init() {}

    public func run() -> String {
        "\(core.process()) | \(feature.executeBar())"
    }
}
