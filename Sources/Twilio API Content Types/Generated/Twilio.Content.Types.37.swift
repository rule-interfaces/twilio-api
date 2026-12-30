public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsPageComponent: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var label: String?

        public init(type: String, label: String? = nil) {
            self.type = type
            self.label = label
        }
    }
}
