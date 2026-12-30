public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupBatchRequest: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var correlationId: String?
        public var fields: [Twilio.Lookups.LookupBatchRequest.Fields]?
        public var countryCode: String?
        public var identityMatch: Twilio.Lookups.IdentityMatchParameters?
        public var reassignedNumber: Twilio.Lookups.ReassignedNumberParameters?
        public var smsPumpingRisk: Twilio.Lookups.RiskParameters?

        public init(
            phoneNumber: String,
            correlationId: String? = nil,
            fields: [Twilio.Lookups.LookupBatchRequest.Fields]? = nil,
            countryCode: String? = nil,
            identityMatch: Twilio.Lookups.IdentityMatchParameters? = nil,
            reassignedNumber: Twilio.Lookups.ReassignedNumberParameters? = nil,
            smsPumpingRisk: Twilio.Lookups.RiskParameters? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.correlationId = correlationId
            self.fields = fields
            self.countryCode = countryCode
            self.identityMatch = identityMatch
            self.reassignedNumber = reassignedNumber
            self.smsPumpingRisk = smsPumpingRisk
        }
    }
}

extension Twilio.Lookups.LookupBatchRequest.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "caller_name": .callerName
            case "sim_swap": .simSwap
            case "call_forwarding": .callForwarding
            case "line_type_intelligence": .lineTypeIntelligence
            case "line_status": .lineStatus
            case "identity_match": .identityMatch
            case "reassigned_number": .reassignedNumber
            case "sms_pumping_risk": .smsPumpingRisk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .callerName: "caller_name"
        case .simSwap: "sim_swap"
        case .callForwarding: "call_forwarding"
        case .lineTypeIntelligence: "line_type_intelligence"
        case .lineStatus: "line_status"
        case .identityMatch: "identity_match"
        case .reassignedNumber: "reassigned_number"
        case .smsPumpingRisk: "sms_pumping_risk"
        case .other(let value): value
        }
    }
}

extension Twilio.Lookups.LookupBatchRequest {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case callerName
        case simSwap
        case callForwarding
        case lineTypeIntelligence
        case lineStatus
        case identityMatch
        case reassignedNumber
        case smsPumpingRisk
        case other(String)
    }
}
