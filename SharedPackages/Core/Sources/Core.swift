import Base

public class CoreService {
    private let base: BaseComponent

    public init() {
        base = BaseComponent()
    }

    public func process() -> String {
        "Core processing with \(base.getIdentifier())"
    }
}
