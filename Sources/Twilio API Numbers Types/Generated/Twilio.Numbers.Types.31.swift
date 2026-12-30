public import Coder
import Form_IETF_RFC_3986
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RegulatoryComplianceSupportingDocumentType: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var machineName: String?
        public var fields: [JSON]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, friendlyName: String? = nil, machineName: String? = nil, fields: [JSON]? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.machineName = machineName
            self.fields = fields
            self.url = url
        }
    }
}
