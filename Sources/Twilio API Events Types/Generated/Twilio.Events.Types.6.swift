public import JSON
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SinkValidate: Hashable, Sendable, JSON.Coded {
        public var result: String?

        public init(result: String? = nil) {
            self.result = result
        }
    }
}
