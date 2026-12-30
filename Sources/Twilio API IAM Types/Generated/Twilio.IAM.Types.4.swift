import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.IAM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RolePermission: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var namespace: String?
        public var product: String?
        public var resource: String?
        public var action: String?
        @Named("externalDescription")
        public var externalDescription: String?

        public init(sid: String? = nil, namespace: String? = nil, product: String? = nil, resource: String? = nil, action: String? = nil, externalDescription: String? = nil) {
            self.sid = sid
            self.namespace = namespace
            self.product = product
            self.resource = resource
            self.action = action
            self.externalDescription = externalDescription
        }
    }
}
