public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1BrandRegistrationsBrandVetting: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var brandSid: String?
        public var brandVettingSid: String?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var vettingId: String?
        public var vettingClass: String?
        public var vettingStatus: String?
        public var vettingProvider: Twilio.Messaging.V1BrandRegistrationsBrandVetting.VettingProvider?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            brandSid: String? = nil,
            brandVettingSid: String? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vettingId: String? = nil,
            vettingClass: String? = nil,
            vettingStatus: String? = nil,
            vettingProvider: Twilio.Messaging.V1BrandRegistrationsBrandVetting.VettingProvider? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.brandSid = brandSid
            self.brandVettingSid = brandVettingSid
            self.dateUpdated = dateUpdated
            self.dateCreated = dateCreated
            self.vettingId = vettingId
            self.vettingClass = vettingClass
            self.vettingStatus = vettingStatus
            self.vettingProvider = vettingProvider
            self.url = url
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrationsBrandVetting.VettingProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "campaign-verify": .campaignVerify
            case "aegis": .aegis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .campaignVerify: "campaign-verify"
        case .aegis: "aegis"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V1BrandRegistrationsBrandVetting {
    public enum VettingProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case campaignVerify
        case aegis
        case other(String)
    }
}
