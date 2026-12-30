import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelligenceConfigurationReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("ruleId")
        public var ruleId: String
        public var version: Int64

        public init(id: String, ruleId: String, version: Int64) {
            self.id = id
            self.ruleId = ruleId
            self.version = version
        }
    }
}
