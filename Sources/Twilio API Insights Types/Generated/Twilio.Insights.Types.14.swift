public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2InboundPhoneNumberReport: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var totalCalls: Int64?
        public var callAnswerScore: Double?
        public var callStatePercentage: Twilio.Insights.V2InboundPhoneNumberReport.CallStatePercentage?
        public var silentCallsPercentage: Double?

        public init(
            handle: String? = nil,
            totalCalls: Int64? = nil,
            callAnswerScore: Double? = nil,
            callStatePercentage: Twilio.Insights.V2InboundPhoneNumberReport.CallStatePercentage? = nil,
            silentCallsPercentage: Double? = nil
        ) {
            self.handle = handle
            self.totalCalls = totalCalls
            self.callAnswerScore = callAnswerScore
            self.callStatePercentage = callStatePercentage
            self.silentCallsPercentage = silentCallsPercentage
        }
    }
}

extension Twilio.Insights.V2InboundPhoneNumberReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallStatePercentage: Hashable, Sendable, JSON.Coded {
        public var completed: Double?
        public var fail: Double?
        public var busy: Double?
        public var noanswer: Double?
        public var canceled: Double?

        public init(completed: Double? = nil, fail: Double? = nil, busy: Double? = nil, noanswer: Double? = nil, canceled: Double? = nil) {
            self.completed = completed
            self.fail = fail
            self.busy = busy
            self.noanswer = noanswer
            self.canceled = canceled
        }
    }
}
