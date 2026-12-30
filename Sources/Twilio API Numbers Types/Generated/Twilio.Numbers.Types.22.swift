public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceBundleEvaluation: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var regulationSid: String?
        public var bundleSid: String?
        public var status: Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation.Status?
        public var results: [JSON]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            regulationSid: String? = nil,
            bundleSid: String? = nil,
            status: Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation.Status? = nil,
            results: [JSON]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.regulationSid = regulationSid
            self.bundleSid = bundleSid
            self.status = status
            self.results = results
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}

extension Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation.Status {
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

extension Twilio.Numbers.V2RegulatoryComplianceBundleEvaluation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case noncompliant
        case other(String)
    }
}
