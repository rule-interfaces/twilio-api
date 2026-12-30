public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationAttempt: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var verificationSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var conversionStatus: Twilio.Verify.VerificationAttempt.ConversionStatus?
        public var channel: Twilio.Verify.VerificationAttempt.Channel?
        public var price: JSON?
        public var channelData: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            verificationSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            conversionStatus: Twilio.Verify.VerificationAttempt.ConversionStatus? = nil,
            channel: Twilio.Verify.VerificationAttempt.Channel? = nil,
            price: JSON? = nil,
            channelData: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.verificationSid = verificationSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.conversionStatus = conversionStatus
            self.channel = channel
            self.price = price
            self.channelData = channelData
            self.url = url
        }
    }
}

extension Twilio.Verify.VerificationAttempt.ConversionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "converted": .converted
            case "unconverted": .unconverted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .converted: "converted"
        case .unconverted: "unconverted"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.VerificationAttempt.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "call": .call
            case "email": .email
            case "whatsapp": .whatsapp
            case "rbm": .rbm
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
        case .rbm: "rbm"
        case .other(let value): value
        }
    }
}

extension Twilio.Verify.VerificationAttempt {
    public enum ConversionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case converted
        case unconverted
        case other(String)
    }
}

extension Twilio.Verify.VerificationAttempt {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case call
        case email
        case whatsapp
        case rbm
        case other(String)
    }
}
