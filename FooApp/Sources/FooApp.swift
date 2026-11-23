import Core
import FooFeature

public final class FooAppController {
    private let core = CoreService()
    private let feature = FooFeatureImpl()

    public init() {}

    public func run() -> String {
        "\(core.process()) | \(feature.executeFoo())"
    }
}
