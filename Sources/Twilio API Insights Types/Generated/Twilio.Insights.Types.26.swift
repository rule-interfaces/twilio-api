public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldMappingResponse: Hashable, Sendable, JSON.Coded {
        public let category: Twilio.Insights.CustomFieldMappingResponse.Category
        public var name: String
        @Named("entityMetadata")
        public var entityMetadata: Twilio.Insights.EntityMetadata
        public var id: String?
        public var description: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            entityMetadata: Twilio.Insights.EntityMetadata,
            id: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.entityMetadata = entityMetadata
            self.id = id
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.category = .measure
        }

        private init(
            category: Twilio.Insights.CustomFieldMappingResponse.Category,
            name: String,
            entityMetadata: Twilio.Insights.EntityMetadata,
            id: String?,
            description: String?,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.category = category
            self.name = name
            self.entityMetadata = entityMetadata
            self.id = id
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Twilio.Insights.CustomFieldMappingResponse.Category {
    public var description: String { rawValue }
}

extension Twilio.Insights.CustomFieldMappingResponse {
    public enum Category: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case measure = "MEASURE"
    }
}
