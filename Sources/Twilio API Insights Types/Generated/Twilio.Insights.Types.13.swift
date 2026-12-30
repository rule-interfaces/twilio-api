public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2CreateReportResponse: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var reportId: String?
        public var status: Twilio.Insights.V2CreateReportResponse.Status?
        public var requestMeta: Twilio.Insights.ReportMetadata?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            reportId: String? = nil,
            status: Twilio.Insights.V2CreateReportResponse.Status? = nil,
            requestMeta: Twilio.Insights.ReportMetadata? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.reportId = reportId
            self.status = status
            self.requestMeta = requestMeta
            self.url = url
        }
    }
}

extension Twilio.Insights.V2CreateReportResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "running": .running
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .running: "running"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V2CreateReportResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case running
        case completed
        case other(String)
    }
}
