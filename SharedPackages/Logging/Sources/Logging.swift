import Base

public class Logger {
    private let base: BaseComponent
    private var logs: [String] = []

    public init() {
        base = BaseComponent()
    }

    public func log(_ message: String) {
        logs.append("[\(base.getIdentifier())] \(message)")
    }

    public func getLogs() -> [String] {
        logs
    }
}
