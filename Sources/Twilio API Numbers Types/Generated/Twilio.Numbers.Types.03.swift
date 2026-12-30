public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortInRequestList: Hashable, Sendable, JSON.Coded {
        public var portInRequestSid: String?
        public var portInRequestStatus: String?
        public var statusLastUpdatedTimestamp: String?
        public var phoneNumbersRequested: Int64?
        public var phoneNumbersPorted: Int64?
        public var suggestedAction: String?

        public init(
            portInRequestSid: String? = nil,
            portInRequestStatus: String? = nil,
            statusLastUpdatedTimestamp: String? = nil,
            phoneNumbersRequested: Int64? = nil,
            phoneNumbersPorted: Int64? = nil,
            suggestedAction: String? = nil
        ) {
            self.portInRequestSid = portInRequestSid
            self.portInRequestStatus = portInRequestStatus
            self.statusLastUpdatedTimestamp = statusLastUpdatedTimestamp
            self.phoneNumbersRequested = phoneNumbersRequested
            self.phoneNumbersPorted = phoneNumbersPorted
            self.suggestedAction = suggestedAction
        }
    }
}
