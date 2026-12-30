public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverridesResponse: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String?
        public var originalLineType: Twilio.Lookups.OverridesResponse.OriginalLineType?
        public var overriddenLineType: Twilio.Lookups.OverridesResponse.OverriddenLineType?
        public var overrideReason: String?
        public var overrideTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var overriddenByAccountSid: String?

        public init(
            phoneNumber: String? = nil,
            originalLineType: Twilio.Lookups.OverridesResponse.OriginalLineType? = nil,
            overriddenLineType: Twilio.Lookups.OverridesResponse.OverriddenLineType? = nil,
            overrideReason: String? = nil,
            overrideTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            overriddenByAccountSid: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.originalLineType = originalLineType
            self.overriddenLineType = overriddenLineType
            self.overrideReason = overrideReason
            self.overrideTimestamp = overrideTimestamp
            self.overriddenByAccountSid = overriddenByAccountSid
        }
    }
}

extension Twilio.Lookups.OverridesResponse.OriginalLineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mobile": .mobile
            case "landline": .landline
            case "tollFree": .tollFree
            case "fixedVoip": .fixedVoip
            case "nonFixedVoip": .nonFixedVoip
            case "personal": .personal
            case "premium": .premium
            case "voicemail": .voicemail
            case "sharedCost": .sharedCost
            case "uan": .uan
            case "pager": .pager
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobile: "mobile"
        case .landline: "landline"
        case .tollFree: "tollFree"
        case .fixedVoip: "fixedVoip"
        case .nonFixedVoip: "nonFixedVoip"
        case .personal: "personal"
        case .premium: "premium"
        case .voicemail: "voicemail"
        case .sharedCost: "sharedCost"
        case .uan: "uan"
        case .pager: "pager"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Lookups.OverridesResponse.OverriddenLineType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mobile": .mobile
            case "landline": .landline
            case "tollFree": .tollFree
            case "fixedVoip": .fixedVoip
            case "nonFixedVoip": .nonFixedVoip
            case "personal": .personal
            case "premium": .premium
            case "voicemail": .voicemail
            case "sharedCost": .sharedCost
            case "uan": .uan
            case "pager": .pager
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mobile: "mobile"
        case .landline: "landline"
        case .tollFree: "tollFree"
        case .fixedVoip: "fixedVoip"
        case .nonFixedVoip: "nonFixedVoip"
        case .personal: "personal"
        case .premium: "premium"
        case .voicemail: "voicemail"
        case .sharedCost: "sharedCost"
        case .uan: "uan"
        case .pager: "pager"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Twilio.Lookups.OverridesResponse {
    public enum OriginalLineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobile
        case landline
        case tollFree
        case fixedVoip
        case nonFixedVoip
        case personal
        case premium
        case voicemail
        case sharedCost
        case uan
        case pager
        case unknown
        case other(String)
    }
}

extension Twilio.Lookups.OverridesResponse {
    public enum OverriddenLineType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mobile
        case landline
        case tollFree
        case fixedVoip
        case nonFixedVoip
        case personal
        case premium
        case voicemail
        case sharedCost
        case uan
        case pager
        case unknown
        case other(String)
    }
}
