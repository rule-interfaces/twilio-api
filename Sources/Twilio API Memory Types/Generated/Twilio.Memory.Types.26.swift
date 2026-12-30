public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataMapping: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("mappingTo")
        public var mappingTo: Twilio.Memory.DataMappingToTraits
        @Named("mappingFrom")
        public var mappingFrom: Twilio.Memory.DataMappingFromTypes
        public var id: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Int64
        public var description: String?
        @Named("isEnabled")
        public var isEnabled: Bool?

        public init(
            displayName: String,
            mappingTo: Twilio.Memory.DataMappingToTraits,
            mappingFrom: Twilio.Memory.DataMappingFromTypes,
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Int64,
            description: String? = nil,
            isEnabled: Bool? = nil
        ) {
            self.displayName = displayName
            self.mappingTo = mappingTo
            self.mappingFrom = mappingFrom
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.version = version
            self.description = description
            self.isEnabled = isEnabled
        }
    }
}
