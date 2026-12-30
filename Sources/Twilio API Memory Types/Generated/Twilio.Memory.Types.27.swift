public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceList: Hashable, Sendable, JSON.Coded {
        public var stores: [String]?
        public var meta: Twilio.Memory.Meta?

        public init(stores: [String]? = nil, meta: Twilio.Memory.Meta? = nil) {
            self.stores = stores
            self.meta = meta
        }
    }
}
