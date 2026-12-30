public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWorkerReservation: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reservationStatus: Twilio.Taskrouter.WorkspaceWorkerReservation.ReservationStatus?
        public var sid: String?
        public var taskSid: String?
        public var workerName: String?
        public var workerSid: String?
        public var workspaceSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reservationStatus: Twilio.Taskrouter.WorkspaceWorkerReservation.ReservationStatus? = nil,
            sid: String? = nil,
            taskSid: String? = nil,
            workerName: String? = nil,
            workerSid: String? = nil,
            workspaceSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.reservationStatus = reservationStatus
            self.sid = sid
            self.taskSid = taskSid
            self.workerName = workerName
            self.workerSid = workerSid
            self.workspaceSid = workspaceSid
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Taskrouter.WorkspaceWorkerReservation.ReservationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "rejected": .rejected
            case "timeout": .timeout
            case "canceled": .canceled
            case "rescinded": .rescinded
            case "wrapping": .wrapping
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .timeout: "timeout"
        case .canceled: "canceled"
        case .rescinded: "rescinded"
        case .wrapping: "wrapping"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Twilio.Taskrouter.WorkspaceWorkerReservation {
    public enum ReservationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case rejected
        case timeout
        case canceled
        case rescinded
        case wrapping
        case completed
        case other(String)
    }
}
