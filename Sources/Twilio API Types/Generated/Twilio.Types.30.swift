public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingPhoneNumberAssignedAddOn: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var resourceSid: String?
        public var friendlyName: String?
        public var description: String?
        public var configuration: JSON?
        public var uniqueName: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var uri: String?
        public var subresourceUris: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            resourceSid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            configuration: JSON? = nil,
            uniqueName: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            uri: String? = nil,
            subresourceUris: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.resourceSid = resourceSid
            self.friendlyName = friendlyName
            self.description = description
            self.configuration = configuration
            self.uniqueName = uniqueName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.uri = uri
            self.subresourceUris = subresourceUris
        }
    }
}
