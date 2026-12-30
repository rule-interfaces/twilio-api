public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventType: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var schemaId: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var status: String?
        public var documentationUrl: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            type: String? = nil,
            schemaId: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            status: String? = nil,
            documentationUrl: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.type = type
            self.schemaId = schemaId
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
            self.status = status
            self.documentationUrl = documentationUrl
            self.url = url
            self.links = links
        }
    }
}
