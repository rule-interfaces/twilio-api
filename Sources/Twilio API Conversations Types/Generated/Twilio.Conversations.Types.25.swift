public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUser: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var chatServiceSid: String?
        public var roleSid: String?
        public var identity: String?
        public var friendlyName: String?
        public var attributes: String?
        public var isOnline: Bool?
        public var isNotifiable: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            chatServiceSid: String? = nil,
            roleSid: String? = nil,
            identity: String? = nil,
            friendlyName: String? = nil,
            attributes: String? = nil,
            isOnline: Bool? = nil,
            isNotifiable: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.chatServiceSid = chatServiceSid
            self.roleSid = roleSid
            self.identity = identity
            self.friendlyName = friendlyName
            self.attributes = attributes
            self.isOnline = isOnline
            self.isNotifiable = isNotifiable
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
