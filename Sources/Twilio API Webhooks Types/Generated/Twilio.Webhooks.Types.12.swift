public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setting: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Twilio.Webhooks.Setting.TypeValue
        @Named("friendlyName")
        public var friendlyName: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var auth: Twilio.Webhooks.AuthSetting?
        public var signature: Twilio.Webhooks.SignatureSetting?
        public var connection: Twilio.Webhooks.ConnectionSetting?
        @Named("edgeZones")
        public var edgeZones: Twilio.Webhooks.EdgeZones?

        public init(
            id: String,
            type: Twilio.Webhooks.Setting.TypeValue,
            friendlyName: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            auth: Twilio.Webhooks.AuthSetting? = nil,
            signature: Twilio.Webhooks.SignatureSetting? = nil,
            connection: Twilio.Webhooks.ConnectionSetting? = nil,
            edgeZones: Twilio.Webhooks.EdgeZones? = nil
        ) {
            self.id = id
            self.type = type
            self.friendlyName = friendlyName
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.auth = auth
            self.signature = signature
            self.connection = connection
            self.edgeZones = edgeZones
        }
    }
}

extension Twilio.Webhooks.Setting.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SYSTEM": .system
            case "CUSTOMER": .customer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "SYSTEM"
        case .customer: "CUSTOMER"
        case .other(let value): value
        }
    }
}

extension Twilio.Webhooks.Setting {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case customer
        case other(String)
    }
}
