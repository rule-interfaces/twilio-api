public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkerWorkersRealTimeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var activityStatistics: [JSON]?
        public var totalWorkers: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, activityStatistics: [JSON]? = nil, totalWorkers: Int64? = nil, workspaceSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.activityStatistics = activityStatistics
            self.totalWorkers = totalWorkers
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
