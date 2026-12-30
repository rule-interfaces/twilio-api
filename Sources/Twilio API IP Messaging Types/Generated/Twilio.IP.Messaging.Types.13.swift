public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ServiceChannelMember: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var channelSid: String?
        public var serviceSid: String?
        public var identity: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var roleSid: String?
        public var lastConsumedMessageIndex: Int64?
        public var lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var attributes: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            channelSid: String? = nil,
            serviceSid: String? = nil,
            identity: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            roleSid: String? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            attributes: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.channelSid = channelSid
            self.serviceSid = serviceSid
            self.identity = identity
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.roleSid = roleSid
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.lastConsumptionTimestamp = lastConsumptionTimestamp
            self.url = url
            self.attributes = attributes
        }
    }
}
