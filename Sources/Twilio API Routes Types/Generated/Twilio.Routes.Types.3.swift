public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2Trunks: Hashable, Sendable, JSON.Coded {
        public var sipTrunkDomain: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var voiceRegion: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sipTrunkDomain: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            voiceRegion: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sipTrunkDomain = sipTrunkDomain
            self.url = url
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.voiceRegion = voiceRegion
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}
