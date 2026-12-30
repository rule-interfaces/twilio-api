public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookupJobResponse: Hashable, Sendable, JSON.Coded {
        public var jobSid: String?
        public var friendlyName: String?
        public var description: String?
        public var status: Twilio.Lookups.LookupJobResponse.Status?
        public var thresholds: Twilio.Lookups.JobThresholds?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: Twilio.Lookups.JobResult?
        public var twilioErrorCode: Int64?

        public init(
            jobSid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            status: Twilio.Lookups.LookupJobResponse.Status? = nil,
            thresholds: Twilio.Lookups.JobThresholds? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: Twilio.Lookups.JobResult? = nil,
            twilioErrorCode: Int64? = nil
        ) {
            self.jobSid = jobSid
            self.friendlyName = friendlyName
            self.description = description
            self.status = status
            self.thresholds = thresholds
            self.createdAt = createdAt
            self.completedAt = completedAt
            self.result = result
            self.twilioErrorCode = twilioErrorCode
        }
    }
}

extension Twilio.Lookups.LookupJobResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "FILE_RECEIVED": .fileReceived
            case "QUEUED": .queued
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "STOPPED": .stopped
            case "STOP_REQUESTED": .stopRequested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .fileReceived: "FILE_RECEIVED"
        case .queued: "QUEUED"
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .stopped: "STOPPED"
        case .stopRequested: "STOP_REQUESTED"
        case .other(let value): value
        }
    }
}

extension Twilio.Lookups.LookupJobResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case fileReceived
        case queued
        case inProgress
        case completed
        case failed
        case stopped
        case stopRequested
        case other(String)
    }
}
