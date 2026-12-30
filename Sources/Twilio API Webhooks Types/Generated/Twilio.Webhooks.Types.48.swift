public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationError: Hashable, Sendable, JSON.Coded {
        public var type: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var title: String
        public var code: Int64
        public var detail: String

        public init(type: Coder::Coder.Text<IETF.RFC.`3986`.URI>, title: String, code: Int64, detail: String) {
            self.type = type
            self.title = title
            self.code = code
            self.detail = detail
        }
    }
}
