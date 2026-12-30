import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityMetadata: Hashable, Sendable, JSON.Coded {
        @Named("sourceType")
        public let sourceType: Twilio.Insights.EntityMetadata.SourceType
        @Named("intelligenceOperator")
        public var intelligenceOperator: Twilio.Insights.IntelligenceOperatorSource?

        public init(intelligenceOperator: Twilio.Insights.IntelligenceOperatorSource? = nil) {
            self.intelligenceOperator = intelligenceOperator
            self.sourceType = .intelligenceOperator
        }

        private init(sourceType: Twilio.Insights.EntityMetadata.SourceType, intelligenceOperator: Twilio.Insights.IntelligenceOperatorSource?) {
            self.sourceType = sourceType
            self.intelligenceOperator = intelligenceOperator
        }
    }
}

extension Twilio.Insights.EntityMetadata.SourceType {
    public var description: String { rawValue }
}

extension Twilio.Insights.EntityMetadata {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case intelligenceOperator = "INTELLIGENCE_OPERATOR"
    }
}
