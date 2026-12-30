public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkerWorkersCumulativeStatistics: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var activityDurations: [JSON]?
        public var reservationsCreated: Int64?
        public var reservationsAccepted: Int64?
        public var reservationsRejected: Int64?
        public var reservationsTimedOut: Int64?
        public var reservationsCanceled: Int64?
        public var reservationsRescinded: Int64?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            activityDurations: [JSON]? = nil,
            reservationsCreated: Int64? = nil,
            reservationsAccepted: Int64? = nil,
            reservationsRejected: Int64? = nil,
            reservationsTimedOut: Int64? = nil,
            reservationsCanceled: Int64? = nil,
            reservationsRescinded: Int64? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.startTime = startTime
            self.endTime = endTime
            self.activityDurations = activityDurations
            self.reservationsCreated = reservationsCreated
            self.reservationsAccepted = reservationsAccepted
            self.reservationsRejected = reservationsRejected
            self.reservationsTimedOut = reservationsTimedOut
            self.reservationsCanceled = reservationsCanceled
            self.reservationsRescinded = reservationsRescinded
            self.workspaceSid = workspaceSid
            self.url = url
        }
    }
}
