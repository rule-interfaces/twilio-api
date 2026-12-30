public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupBatchResponse: Hashable, Sendable, JSON.Coded {
        public var correlationId: String?
        public var twilioErrorCode: Int64?
        public var callingCountryCode: String?
        public var countryCode: String?
        public var phoneNumber: String?
        public var nationalFormat: String?
        public var valid: Bool?
        public var validationErrors: [String]?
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

        @inline(never)
        public init(
            correlationId: String? = nil,
            twilioErrorCode: Int64? = nil,
            callingCountryCode: String? = nil,
            countryCode: String? = nil,
            phoneNumber: String? = nil,
            nationalFormat: String? = nil,
            valid: Bool? = nil,
            validationErrors: [String]? = nil,
            callerName: Twilio.Lookups.CallerNameInfo? = nil,
            simSwap: Twilio.Lookups.SimSwapInfo? = nil,
            callForwarding: Twilio.Lookups.CallForwardingInfo? = nil,
            lineTypeIntelligence: Twilio.Lookups.LineTypeIntelligenceInfo? = nil,
            lineStatus: Twilio.Lookups.LineStatusInfo? = nil,
            identityMatch: Twilio.Lookups.IdentityMatchInfo? = nil,
            reassignedNumber: Twilio.Lookups.ReassignedNumberInfo? = nil,
            smsPumpingRisk: Twilio.Lookups.SmsPumpingRiskInfo? = nil,
            phoneNumberQualityScore: JSON? = nil,
            preFill: JSON? = nil
        ) {
            self.correlationId = correlationId
            self.twilioErrorCode = twilioErrorCode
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
        }
    }
}
