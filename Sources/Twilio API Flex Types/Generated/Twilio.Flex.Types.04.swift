public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PluginConfiguration: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var name: String?
        public var description: String?
        public var archived: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            name: String? = nil,
            description: String? = nil,
            archived: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.name = name
            self.description = description
            self.archived = archived
            self.dateCreated = dateCreated
            self.url = url
            self.links = links
        }
    }
}
