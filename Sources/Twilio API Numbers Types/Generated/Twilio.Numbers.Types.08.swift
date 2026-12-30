public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingPortability: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var accountSid: String?
        public var portable: Bool?
        public var pinAndAccountNumberRequired: Bool?
        public var notPortableReason: String?
        public var notPortableReasonCode: Int64?
        public var numberType: Twilio.Numbers.V1PortingPortability.NumberType?
        public var country: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            phoneNumber: String? = nil,
            accountSid: String? = nil,
            portable: Bool? = nil,
            pinAndAccountNumberRequired: Bool? = nil,
            notPortableReason: String? = nil,
            notPortableReasonCode: Int64? = nil,
            numberType: Twilio.Numbers.V1PortingPortability.NumberType? = nil,
            country: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.accountSid = accountSid
            self.portable = portable
            self.pinAndAccountNumberRequired = pinAndAccountNumberRequired
            self.notPortableReason = notPortableReason
            self.notPortableReasonCode = notPortableReasonCode
            self.numberType = numberType
            self.country = country
            self.url = url
        }
    }
}

extension Twilio.Numbers.V1PortingPortability.NumberType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCAL": .local
            case "UNKNOWN": .unknown
            case "MOBILE": .mobile
            case "TOLL-FREE": .tollFree
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "LOCAL"
        case .unknown: "UNKNOWN"
        case .mobile: "MOBILE"
        case .tollFree: "TOLL-FREE"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V1PortingPortability {
    public enum NumberType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case unknown
        case mobile
        case tollFree
        case other(String)
    }
}
