public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ServiceChannelMessage: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var attributes: String?
        public var serviceSid: String?
        public var to: String?
        public var channelSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUpdatedBy: String?
        public var wasEdited: Bool?
        public var from: String?
        public var body: String?
        public var index: Int64?
        public var type: String?
        public var media: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            attributes: String? = nil,
            serviceSid: String? = nil,
            to: String? = nil,
            channelSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            wasEdited: Bool? = nil,
            from: String? = nil,
            body: String? = nil,
            index: Int64? = nil,
            type: String? = nil,
            media: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.attributes = attributes
            self.serviceSid = serviceSid
            self.to = to
            self.channelSid = channelSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.lastUpdatedBy = lastUpdatedBy
            self.wasEdited = wasEdited
            self.from = from
            self.body = body
            self.index = index
            self.type = type
            self.media = media
            self.url = url
        }
    }
}
