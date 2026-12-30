public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkerStatistics: Hashable, Sendable, JSON.Coded {
        public var realtime: JSON?
        public var cumulative: JSON?
        public var accountSid: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(realtime: JSON? = nil, cumulative: JSON? = nil, accountSid: String? = nil, workspaceSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.realtime = realtime
            self.cumulative = cumulative
            self.accountSid = accountSid
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
