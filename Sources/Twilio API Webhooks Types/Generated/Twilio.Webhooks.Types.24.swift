public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthProfileSummary: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Twilio.Webhooks.AuthProfileSummary.TypeValue
        @Named("friendlyName")
        public var friendlyName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            type: Twilio.Webhooks.AuthProfileSummary.TypeValue,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.type = type
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Webhooks.AuthProfileSummary.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OAUTH2": .oauth2
            case "BASIC": .basic
            case "DIGEST": .digest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth2: "OAUTH2"
        case .basic: "BASIC"
        case .digest: "DIGEST"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.AuthProfileSummary {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth2
        case basic
        case digest
        case other(String)
    }
}
