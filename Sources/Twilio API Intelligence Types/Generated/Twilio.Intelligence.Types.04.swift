public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptEncryptedOperatorResults: Hashable, Sendable, JSON.Coded {
        public var locations: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var transcriptSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(locations: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil, transcriptSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.locations = locations
            self.transcriptSid = transcriptSid
            self.url = url
        }
    }
}
