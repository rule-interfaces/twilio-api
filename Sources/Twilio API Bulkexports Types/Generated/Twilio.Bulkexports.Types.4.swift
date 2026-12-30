public import JSON
public import JSON_Macros

extension Twilio.Bulkexports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportCustomJob: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var resourceType: String?
        public var startDay: String?
        public var endDay: String?
        public var webhookUrl: String?
        public var webhookMethod: String?
        public var email: String?
        public var jobSid: String?
        public var details: [JSON]?
        public var jobQueuePosition: String?
        public var estimatedCompletionTime: String?

        public init(
            friendlyName: String? = nil,
            resourceType: String? = nil,
            startDay: String? = nil,
            endDay: String? = nil,
            webhookUrl: String? = nil,
            webhookMethod: String? = nil,
            email: String? = nil,
            jobSid: String? = nil,
            details: [JSON]? = nil,
            jobQueuePosition: String? = nil,
            estimatedCompletionTime: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.resourceType = resourceType
            self.startDay = startDay
            self.endDay = endDay
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
            self.email = email
            self.jobSid = jobSid
            self.details = details
            self.jobQueuePosition = jobQueuePosition
            self.estimatedCompletionTime = estimatedCompletionTime
        }
    }
}
