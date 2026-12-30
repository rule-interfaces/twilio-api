public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Bulkexports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportJob: Hashable, Sendable, JSON.Coded {
        public var resourceType: String?
        public var friendlyName: String?
        public var details: [JSON]?
        public var startDay: String?
        public var endDay: String?
        public var jobSid: String?
        public var webhookUrl: String?
        public var webhookMethod: String?
        public var email: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var jobQueuePosition: String?
        public var estimatedCompletionTime: String?

        public init(
            resourceType: String? = nil,
            friendlyName: String? = nil,
            details: [JSON]? = nil,
            startDay: String? = nil,
            endDay: String? = nil,
            jobSid: String? = nil,
            webhookUrl: String? = nil,
            webhookMethod: String? = nil,
            email: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            jobQueuePosition: String? = nil,
            estimatedCompletionTime: String? = nil
        ) {
            self.resourceType = resourceType
            self.friendlyName = friendlyName
            self.details = details
            self.startDay = startDay
            self.endDay = endDay
            self.jobSid = jobSid
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
            self.email = email
            self.url = url
            self.jobQueuePosition = jobQueuePosition
            self.estimatedCompletionTime = estimatedCompletionTime
        }
    }
}
