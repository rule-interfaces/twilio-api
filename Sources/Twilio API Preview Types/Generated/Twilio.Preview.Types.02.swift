public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Preview {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedNumbersAuthorizationDocument: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var addressSid: String?
        public var status: Twilio.Preview.HostedNumbersAuthorizationDocument.Status?
        public var email: String?
        public var ccEmails: [String]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            addressSid: String? = nil,
            status: Twilio.Preview.HostedNumbersAuthorizationDocument.Status? = nil,
            email: String? = nil,
            ccEmails: [String]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.addressSid = addressSid
            self.status = status
            self.email = email
            self.ccEmails = ccEmails
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Preview.HostedNumbersAuthorizationDocument.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opened": .opened
            case "signing": .signing
            case "signed": .signed
            case "canceled": .canceled
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opened: "opened"
        case .signing: "signing"
        case .signed: "signed"
        case .canceled: "canceled"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Preview.HostedNumbersAuthorizationDocument {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opened
        case signing
        case signed
        case canceled
        case failed
        case other(String)
    }
}
