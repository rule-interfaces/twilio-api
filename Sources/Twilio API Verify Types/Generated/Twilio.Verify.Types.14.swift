public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceVerificationCheck: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var to: String?
        public var channel: Twilio.Verify.ServiceVerificationCheck.Channel?
        public var status: String?
        public var valid: Bool?
        public var amount: String?
        public var payee: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var snaAttemptsErrorCodes: [JSON]?

        public init(
            sid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            to: String? = nil,
            channel: Twilio.Verify.ServiceVerificationCheck.Channel? = nil,
            status: String? = nil,
            valid: Bool? = nil,
            amount: String? = nil,
            payee: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            snaAttemptsErrorCodes: [JSON]? = nil
        ) {
            self.sid = sid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.to = to
            self.channel = channel
            self.status = status
            self.valid = valid
            self.amount = amount
            self.payee = payee
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.snaAttemptsErrorCodes = snaAttemptsErrorCodes
        }
    }
}

extension Twilio.Verify.ServiceVerificationCheck.Channel {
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

extension Twilio.Verify.ServiceVerificationCheck {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case call
        case email
        case whatsapp
        case sna
        case other(String)
    }
}
