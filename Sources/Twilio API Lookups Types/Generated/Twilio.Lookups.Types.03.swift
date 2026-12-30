public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupResponse: Hashable, Sendable, JSON.Coded {
        public var callingCountryCode: String?
        public var countryCode: String?
        public var phoneNumber: String?
        public var nationalFormat: String?
        public var valid: Bool?
        public var validationErrors: [Twilio.Lookups.LookupResponse.ValidationErrors]?
        public var callerName: Twilio.Lookups.CallerNameInfo?
        public var simSwap: Twilio.Lookups.SimSwapInfo?
        public var callForwarding: Twilio.Lookups.CallForwardingInfo?
        public var lineTypeIntelligence: Twilio.Lookups.LineTypeIntelligenceInfo?
        public var lineStatus: Twilio.Lookups.LineStatusInfo?
        public var identityMatch: Twilio.Lookups.IdentityMatchInfo?
        public var reassignedNumber: Twilio.Lookups.ReassignedNumberInfo?
        public var smsPumpingRisk: Twilio.Lookups.SmsPumpingRiskInfo?
        public var phoneNumberQualityScore: JSON?
        public var preFill: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        @inline(never)
        public init(
            callingCountryCode: String? = nil,
            countryCode: String? = nil,
            phoneNumber: String? = nil,
            nationalFormat: String? = nil,
            valid: Bool? = nil,
            validationErrors: [Twilio.Lookups.LookupResponse.ValidationErrors]? = nil,
            callerName: Twilio.Lookups.CallerNameInfo? = nil,
            simSwap: Twilio.Lookups.SimSwapInfo? = nil,
            callForwarding: Twilio.Lookups.CallForwardingInfo? = nil,
            lineTypeIntelligence: Twilio.Lookups.LineTypeIntelligenceInfo? = nil,
            lineStatus: Twilio.Lookups.LineStatusInfo? = nil,
            identityMatch: Twilio.Lookups.IdentityMatchInfo? = nil,
            reassignedNumber: Twilio.Lookups.ReassignedNumberInfo? = nil,
            smsPumpingRisk: Twilio.Lookups.SmsPumpingRiskInfo? = nil,
            phoneNumberQualityScore: JSON? = nil,
            preFill: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.callingCountryCode = callingCountryCode
            self.countryCode = countryCode
            self.phoneNumber = phoneNumber
            self.nationalFormat = nationalFormat
            self.valid = valid
            self.validationErrors = validationErrors
            self.callerName = callerName
            self.simSwap = simSwap
            self.callForwarding = callForwarding
            self.lineTypeIntelligence = lineTypeIntelligence
            self.lineStatus = lineStatus
            self.identityMatch = identityMatch
            self.reassignedNumber = reassignedNumber
            self.smsPumpingRisk = smsPumpingRisk
            self.phoneNumberQualityScore = phoneNumberQualityScore
            self.preFill = preFill
            self.url = url
        }
    }
}

extension Twilio.Lookups.LookupResponse.ValidationErrors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TOO_SHORT": .tooShort
            case "TOO_LONG": .tooLong
            case "INVALID_BUT_POSSIBLE": .invalidButPossible
            case "INVALID_COUNTRY_CODE": .invalidCountryCode
            case "INVALID_LENGTH": .invalidLength
            case "NOT_A_NUMBER": .notANumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tooShort: "TOO_SHORT"
        case .tooLong: "TOO_LONG"
        case .invalidButPossible: "INVALID_BUT_POSSIBLE"
        case .invalidCountryCode: "INVALID_COUNTRY_CODE"
        case .invalidLength: "INVALID_LENGTH"
        case .notANumber: "NOT_A_NUMBER"
        case .other(let value): value
        }
    }
}

extension Twilio.Lookups.LookupResponse {
    public enum ValidationErrors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tooShort
        case tooLong
        case invalidButPossible
        case invalidCountryCode
        case invalidLength
        case notANumber
        case other(String)
    }
}
