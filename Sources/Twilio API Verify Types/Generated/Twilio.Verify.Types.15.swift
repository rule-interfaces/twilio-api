public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Form: Hashable, Sendable, JSON.Coded {
        public var formType: String?
        public var forms: JSON?
        public var formMeta: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(formType: String? = nil, forms: JSON? = nil, formMeta: JSON? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.formType = formType
            self.forms = forms
            self.formMeta = formMeta
            self.url = url
        }
    }
}
