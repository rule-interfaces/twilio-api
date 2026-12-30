public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CaptureRule: Hashable, Sendable, JSON.Coded {
        public var from: String
        public var to: String
        public var metadata: [String: String]?

        public init(from: String, to: String, metadata: [String: String]? = nil) {
            self.from = from
            self.to = to
            self.metadata = metadata
        }
    }
}
