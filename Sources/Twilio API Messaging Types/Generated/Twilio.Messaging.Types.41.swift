public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RcsComplianceCountryResponse: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var registrationSid: String?
        public var status: Twilio.Messaging.V2RcsComplianceCountryResponse.Status?
        public var carriers: [Twilio.Messaging.V2RcsCarrier]?

        public init(country: String, registrationSid: String? = nil, status: Twilio.Messaging.V2RcsComplianceCountryResponse.Status? = nil, carriers: [Twilio.Messaging.V2RcsCarrier]? = nil) {
            self.country = country
            self.registrationSid = registrationSid
            self.status = status
            self.carriers = carriers
        }
    }
}

extension Twilio.Messaging.V2RcsComplianceCountryResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONLINE": .online
            case "OFFLINE": .offline
            case "TWILIO_REVIEW": .twilioReview
            case "PENDING_VERIFICATION": .pendingVerification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .online: "ONLINE"
        case .offline: "OFFLINE"
        case .twilioReview: "TWILIO_REVIEW"
        case .pendingVerification: "PENDING_VERIFICATION"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2RcsComplianceCountryResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case online
        case offline
        case twilioReview
        case pendingVerification
        case other(String)
    }
}
