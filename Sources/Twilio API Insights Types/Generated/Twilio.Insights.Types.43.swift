import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelligenceOperatorSource: Hashable, Sendable, JSON.Coded {
        @Named("operatorId")
        public var operatorId: String
        public var field: String
        @Named("operatorName")
        public var operatorName: String?

        public init(operatorId: String, field: String, operatorName: String? = nil) {
            self.operatorId = operatorId
            self.field = field
            self.operatorName = operatorName
        }
    }
}
