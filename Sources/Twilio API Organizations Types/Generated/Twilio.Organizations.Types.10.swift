public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicApiRoleAssignmentResponse: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var roleSid: String?
        public var scope: String?
        public var identity: String?
        public var resourceType: String?
        public var resourceId: String?

        public init(sid: String? = nil, roleSid: String? = nil, scope: String? = nil, identity: String? = nil, resourceType: String? = nil, resourceId: String? = nil) {
            self.sid = sid
            self.roleSid = roleSid
            self.scope = scope
            self.identity = identity
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}
