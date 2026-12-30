import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityMetadataUpdate: Hashable, Sendable, JSON.Coded {
        @Named("sourceType")
        public let sourceType: Twilio.Insights.EntityMetadataUpdate.SourceType
        @Named("intelligenceOperator")
        public var intelligenceOperator: Twilio.Insights.IntelligenceOperatorSourceUpdate?

        public init(intelligenceOperator: Twilio.Insights.IntelligenceOperatorSourceUpdate? = nil) {
            self.intelligenceOperator = intelligenceOperator
            self.sourceType = .intelligenceOperator
        }

        private init(sourceType: Twilio.Insights.EntityMetadataUpdate.SourceType, intelligenceOperator: Twilio.Insights.IntelligenceOperatorSourceUpdate?) {
            self.sourceType = sourceType
            self.intelligenceOperator = intelligenceOperator
        }
    }
}

extension Twilio.Insights.EntityMetadataUpdate.SourceType {
    public var description: String { rawValue }
}

extension Twilio.Insights.EntityMetadataUpdate {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case intelligenceOperator = "INTELLIGENCE_OPERATOR"
    }
}
