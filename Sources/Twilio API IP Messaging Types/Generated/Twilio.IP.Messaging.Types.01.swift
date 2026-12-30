public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceChannelInvite: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var channelSid: String?
        public var serviceSid: String?
        public var identity: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var roleSid: String?
        public var createdBy: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            channelSid: String? = nil,
            serviceSid: String? = nil,
            identity: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            roleSid: String? = nil,
            createdBy: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.channelSid = channelSid
            self.serviceSid = serviceSid
            self.identity = identity
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.roleSid = roleSid
            self.createdBy = createdBy
            self.url = url
        }
    }
}
