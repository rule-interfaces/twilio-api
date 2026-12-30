public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordingAddOnResultPayload: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var addOnResultSid: String?
        public var accountSid: String?
        public var label: String?
        public var addOnSid: String?
        public var addOnConfigurationSid: String?
        public var contentType: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var referenceSid: String?
        public var subresourceUris: JSON?

        public init(
            sid: String? = nil,
            addOnResultSid: String? = nil,
            accountSid: String? = nil,
            label: String? = nil,
            addOnSid: String? = nil,
            addOnConfigurationSid: String? = nil,
            contentType: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            referenceSid: String? = nil,
            subresourceUris: JSON? = nil
        ) {
            self.sid = sid
            self.addOnResultSid = addOnResultSid
            self.accountSid = accountSid
            self.label = label
            self.addOnSid = addOnSid
            self.addOnConfigurationSid = addOnConfigurationSid
            self.contentType = contentType
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.referenceSid = referenceSid
            self.subresourceUris = subresourceUris
        }
    }
}
