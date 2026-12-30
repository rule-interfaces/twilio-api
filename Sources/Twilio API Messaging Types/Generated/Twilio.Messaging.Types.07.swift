public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceChannelSender: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var messagingServiceSid: String?
        public var sid: String?
        public var sender: String?
        public var senderType: String?
        public var countryCode: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            messagingServiceSid: String? = nil,
            sid: String? = nil,
            sender: String? = nil,
            senderType: String? = nil,
            countryCode: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.messagingServiceSid = messagingServiceSid
            self.sid = sid
            self.sender = sender
            self.senderType = senderType
            self.countryCode = countryCode
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
