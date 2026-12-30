public import JSON
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2WebChannel: Hashable, Sendable, JSON.Coded {
        public var conversationSid: String?
        public var identity: String?

        public init(conversationSid: String? = nil, identity: String? = nil) {
            self.conversationSid = conversationSid
            self.identity = identity
        }
    }
}
