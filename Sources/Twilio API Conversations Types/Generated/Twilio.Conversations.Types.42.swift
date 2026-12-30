public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2SendMessageContent: Hashable, Sendable, JSON.Coded {
        public var text: String?
        @Named("contentId")
        public var contentId: String?
        public var variables: [String: String]?
        @Named("mediaUrls")
        public var mediaUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?

        public init(text: String? = nil, contentId: String? = nil, variables: [String: String]? = nil, mediaUrls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil) {
            self.text = text
            self.contentId = contentId
            self.variables = variables
            self.mediaUrls = mediaUrls
        }
    }
}
