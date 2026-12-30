public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportMetadata: Hashable, Sendable, JSON.Coded {
        public var startDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filters: [Twilio.Insights.ReportFilter]?

        public init(
            startDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDatetime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filters: [Twilio.Insights.ReportFilter]? = nil
        ) {
            self.startDatetime = startDatetime
            self.endDatetime = endDatetime
            self.filters = filters
        }
    }
}
