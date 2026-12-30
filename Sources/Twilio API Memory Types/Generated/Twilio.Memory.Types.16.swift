import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityProfilesMeta: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("nextToken")
        public var nextToken: String?
        @Named("previousToken")
        public var previousToken: String?

        public init(key: String? = nil, pageSize: Int64? = nil, nextToken: String? = nil, previousToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.nextToken = nextToken
            self.previousToken = previousToken
        }
    }
}
