public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ChannelsSenderOfflineReasonsItems: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var moreInfo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(code: String? = nil, message: String? = nil, moreInfo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.code = code
            self.message = message
            self.moreInfo = moreInfo
        }
    }
}
