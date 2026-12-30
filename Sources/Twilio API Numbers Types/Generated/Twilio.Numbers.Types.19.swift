public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2BulkHostedNumberOrder: Hashable, Sendable, JSON.Coded {
        public var bulkHostingSid: String?
        public var requestStatus: Twilio.Numbers.V2BulkHostedNumberOrder.RequestStatus?
        public var friendlyName: String?
        public var notificationEmail: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var totalCount: Int64?
        public var results: [JSON]?

        public init(
            bulkHostingSid: String? = nil,
            requestStatus: Twilio.Numbers.V2BulkHostedNumberOrder.RequestStatus? = nil,
            friendlyName: String? = nil,
            notificationEmail: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            totalCount: Int64? = nil,
            results: [JSON]? = nil
        ) {
            self.bulkHostingSid = bulkHostingSid
            self.requestStatus = requestStatus
            self.friendlyName = friendlyName
            self.notificationEmail = notificationEmail
            self.dateCreated = dateCreated
            self.dateCompleted = dateCompleted
            self.url = url
            self.totalCount = totalCount
            self.results = results
        }
    }
}

extension Twilio.Numbers.V2BulkHostedNumberOrder.RequestStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUEUED": .queued
            case "IN_PROGRESS": .inProgress
            case "PROCESSED": .processed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "QUEUED"
        case .inProgress: "IN_PROGRESS"
        case .processed: "PROCESSED"
        case .other(let value): value
        }
    }
}

extension Twilio.Numbers.V2BulkHostedNumberOrder {
    public enum RequestStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case inProgress
        case processed
        case other(String)
    }
}
