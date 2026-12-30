public import JSON
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2FlowValidate: Hashable, Sendable, JSON.Coded {
        public var valid: Bool?

        public init(valid: Bool? = nil) {
            self.valid = valid
        }
    }
}
