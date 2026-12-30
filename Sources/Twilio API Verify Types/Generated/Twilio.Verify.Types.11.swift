public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceVerification: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var to: String?
        public var channel: Twilio.Verify.ServiceVerification.Channel?
        public var status: String?
        public var valid: Bool?
        public var lookup: JSON?
        public var amount: String?
        public var payee: String?
        public var sendCodeAttempts: [JSON]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sna: JSON?
        public var riskResponse: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            to: String? = nil,
            channel: Twilio.Verify.ServiceVerification.Channel? = nil,
            status: String? = nil,
            valid: Bool? = nil,
            lookup: JSON? = nil,
            amount: String? = nil,
            payee: String? = nil,
            sendCodeAttempts: [JSON]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sna: JSON? = nil,
            riskResponse: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.to = to
            self.channel = channel
            self.status = status
            self.valid = valid
            self.lookup = lookup
            self.amount = amount
            self.payee = payee
            self.sendCodeAttempts = sendCodeAttempts
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sna = sna
            self.riskResponse = riskResponse
            self.url = url
        }
    }
}

extension Twilio.Verify.ServiceVerification.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "call": .call
            case "email": .email
            case "whatsapp": .whatsapp
            case "sna": .sna
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .call: "call"
        case .email: "email"
        case .whatsapp: "whatsapp"
        case .sna: "sna"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.ServiceVerification {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case call
        case email
        case whatsapp
        case sna
        case other(String)
    }
}
