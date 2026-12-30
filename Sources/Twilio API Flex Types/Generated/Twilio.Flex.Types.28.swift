public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ProvisioningStatus: Hashable, Sendable, JSON.Coded {
        public var status: Twilio.Flex.V1ProvisioningStatus.Status?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(status: Twilio.Flex.V1ProvisioningStatus.Status? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.status = status
            self.url = url
        }
    }
}

extension Twilio.Flex.V1ProvisioningStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "in-progress": .inProgress
            case "not-configured": .notConfigured
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inProgress: "in-progress"
        case .notConfigured: "not-configured"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1ProvisioningStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inProgress
        case notConfigured
        case failed
        case other(String)
    }
}
