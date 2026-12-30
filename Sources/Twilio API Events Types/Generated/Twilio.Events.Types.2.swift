public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaVersion: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var schemaVersion: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var raw: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            id: String? = nil,
            schemaVersion: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            raw: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.id = id
            self.schemaVersion = schemaVersion
            self.dateCreated = dateCreated
            self.url = url
            self.raw = raw
        }
    }
}
