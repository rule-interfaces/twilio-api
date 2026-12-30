public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Routes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V3ShortCode: Hashable, Sendable, JSON.Coded {
        @Named("isoCountryCode")
        public var isoCountryCode: String?
        @Named("shortCode")
        public var shortCode: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("accountSid")
        public var accountSid: String?
        @Named("friendlyName")
        public var friendlyName: String?
        @Named("messagingRegion")
        public var messagingRegion: String?
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            isoCountryCode: String? = nil,
            shortCode: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            messagingRegion: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.isoCountryCode = isoCountryCode
            self.shortCode = shortCode
            self.url = url
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.messagingRegion = messagingRegion
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}
