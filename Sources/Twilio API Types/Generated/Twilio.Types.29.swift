public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncomingPhoneNumberAssignedAddOnExtension: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var resourceSid: String?
        public var assignedAddOnSid: String?
        public var friendlyName: String?
        public var productName: String?
        public var uniqueName: String?
        public var uri: String?
        public var enabled: Bool?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            resourceSid: String? = nil,
            assignedAddOnSid: String? = nil,
            friendlyName: String? = nil,
            productName: String? = nil,
            uniqueName: String? = nil,
            uri: String? = nil,
            enabled: Bool? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.resourceSid = resourceSid
            self.assignedAddOnSid = assignedAddOnSid
            self.friendlyName = friendlyName
            self.productName = productName
            self.uniqueName = uniqueName
            self.uri = uri
            self.enabled = enabled
        }
    }
}
