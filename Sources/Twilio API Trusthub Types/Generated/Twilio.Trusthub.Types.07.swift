public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerProfileEvaluation: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var policySid: String?
        public var customerProfileSid: String?
        public var status: Twilio.Trusthub.CustomerProfileEvaluation.Status?
        public var results: [JSON]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            policySid: String? = nil,
            customerProfileSid: String? = nil,
            status: Twilio.Trusthub.CustomerProfileEvaluation.Status? = nil,
            results: [JSON]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.policySid = policySid
            self.customerProfileSid = customerProfileSid
            self.status = status
            self.results = results
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}

extension Twilio.Trusthub.CustomerProfileEvaluation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliant": .compliant
            case "noncompliant": .noncompliant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "compliant"
        case .noncompliant: "noncompliant"
        case .other(let value): value
        }
    }
}

extension Twilio.Trusthub.CustomerProfileEvaluation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case noncompliant
        case other(String)
    }
}
