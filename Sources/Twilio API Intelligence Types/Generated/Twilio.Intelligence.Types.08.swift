public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptMedia: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var mediaUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var serviceSid: String?
        public var sid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            mediaUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            serviceSid: String? = nil,
            sid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.mediaUrl = mediaUrl
            self.serviceSid = serviceSid
            self.sid = sid
            self.url = url
        }
    }
}
