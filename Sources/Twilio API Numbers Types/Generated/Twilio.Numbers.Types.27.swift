public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceEndUser: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var type: Twilio.Numbers.V2RegulatoryComplianceEndUser.TypeValue?
        public var attributes: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            type: Twilio.Numbers.V2RegulatoryComplianceEndUser.TypeValue? = nil,
            attributes: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.type = type
            self.attributes = attributes
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceEndUser.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "individual": .individual
            case "business": .business
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .individual: "individual"
        case .business: "business"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceEndUser {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case individual
        case business
        case other(String)
    }
}
