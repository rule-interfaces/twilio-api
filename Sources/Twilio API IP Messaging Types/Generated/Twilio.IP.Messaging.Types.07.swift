public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUser: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var attributes: String?
        public var friendlyName: String?
        public var roleSid: String?
        public var identity: String?
        public var isOnline: Bool?
        public var isNotifiable: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var joinedChannelsCount: Int64?
        public var links: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            attributes: String? = nil,
            friendlyName: String? = nil,
            roleSid: String? = nil,
            identity: String? = nil,
            isOnline: Bool? = nil,
            isNotifiable: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            joinedChannelsCount: Int64? = nil,
            links: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.attributes = attributes
            self.friendlyName = friendlyName
            self.roleSid = roleSid
            self.identity = identity
            self.isOnline = isOnline
            self.isNotifiable = isNotifiable
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.joinedChannelsCount = joinedChannelsCount
            self.links = links
            self.url = url
        }
    }
}
