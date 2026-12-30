public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimMeta: Hashable, Sendable, JSON.Coded {
        @Named("resourceType")
        public var resourceType: String?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastModified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        public init(
            resourceType: String? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.resourceType = resourceType
            self.created = created
            self.lastModified = lastModified
            self.version = version
        }
    }
}
