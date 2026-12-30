public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DialingPermissionsSettings: Hashable, Sendable, JSON.Coded {
        public var dialingPermissionsInheritance: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(dialingPermissionsInheritance: Bool? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.dialingPermissionsInheritance = dialingPermissionsInheritance
            self.url = url
        }
    }
}
