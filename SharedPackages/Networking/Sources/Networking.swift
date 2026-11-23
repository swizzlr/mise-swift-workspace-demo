import Core
import Logging

public class NetworkClient {
    private let service: CoreService
    private let logger: Logger

    public init() {
        service = CoreService()
        logger = Logger()
    }

    public func fetch() -> String {
        logger.log("Starting network request")
        let result = service.process()
        logger.log("Request completed")
        return result
    }
}
