public import JSON
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortInRequestListMeta: Hashable, Sendable, JSON.Coded {
        public var previousToken: String?
        public var nextToken: String?

        public init(previousToken: String? = nil, nextToken: String? = nil) {
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}
