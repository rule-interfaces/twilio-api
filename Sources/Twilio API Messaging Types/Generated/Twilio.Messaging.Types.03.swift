public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ExternalCampaign: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var campaignId: String?
        public var messagingServiceSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(sid: String? = nil, accountSid: String? = nil, campaignId: String? = nil, messagingServiceSid: String? = nil, dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.sid = sid
            self.accountSid = accountSid
            self.campaignId = campaignId
            self.messagingServiceSid = messagingServiceSid
            self.dateCreated = dateCreated
        }
    }
}
