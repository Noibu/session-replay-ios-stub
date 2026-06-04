import Foundation

public enum NoibuPrivacyMode: String {
    case maskAll = "MASK_ALL"
    case maskSensitive = "MASK_SENSITIVE"
    case allowAll = "ALLOW_ALL"
}

public struct NoibuConfig {
    public let domain: String
    public let environment: String
    public let sampleRate: Double
    public let privacyMode: NoibuPrivacyMode
    public let firstPartyHosts: [String]

    public init(
        domain: String,
        environment: String = "test",
        sampleRate: Double = 100.0,
        privacyMode: NoibuPrivacyMode = .maskSensitive,
        firstPartyHosts: [String] = []
    ) {
        self.domain = domain
        self.environment = environment
        self.sampleRate = sampleRate
        self.privacyMode = privacyMode
        self.firstPartyHosts = firstPartyHosts
    }
}

public class Noibu {
    public static let shared = Noibu()
    public var isInitialized: Bool { false }
    private init() {}

    public func initialize(configuration: NoibuConfig) {}
    public func didNavigate(pageName: String? = nil) {}

    @discardableResult
    public func addCustomAttribute(name: String, value: String) -> Bool { false }

    public func addError(message: String, stack: String? = nil, attributes: [String: String] = [:]) {}
    public func addError(_ error: NSError, attributes: [String: String] = [:]) {}
    public func addError(_ error: Error, attributes: [String: String] = [:]) {}
}
