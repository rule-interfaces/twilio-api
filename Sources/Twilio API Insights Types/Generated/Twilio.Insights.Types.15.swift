public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2OutboundPhoneNumberReport: Hashable, Sendable, JSON.Coded {
        public var handle: String?
        public var totalCalls: Int64?
        public var callAnswerScore: Double?
        public var callsByDeviceType: [String: Int64]?
        public var answerRateDeviceType: [String: Double]?
        public var callStatePercentage: Twilio.Insights.V2OutboundPhoneNumberReport.CallStatePercentage?
        public var blockedCallsByCarrier: [Twilio.Insights.CountyCarrierValue]?
        public var silentCallsPercentage: Double?
        public var shortDurationCallsPercentage: Double?
        public var longDurationCallsPercentage: Double?
        public var potentialRobocallsPercentage: Double?
        public var answeringMachineDetection: Twilio.Insights.V2OutboundPhoneNumberReport.AnsweringMachineDetection?

        public init(
            handle: String? = nil,
            totalCalls: Int64? = nil,
            callAnswerScore: Double? = nil,
            callsByDeviceType: [String: Int64]? = nil,
            answerRateDeviceType: [String: Double]? = nil,
            callStatePercentage: Twilio.Insights.V2OutboundPhoneNumberReport.CallStatePercentage? = nil,
            blockedCallsByCarrier: [Twilio.Insights.CountyCarrierValue]? = nil,
            silentCallsPercentage: Double? = nil,
            shortDurationCallsPercentage: Double? = nil,
            longDurationCallsPercentage: Double? = nil,
            potentialRobocallsPercentage: Double? = nil,
            answeringMachineDetection: Twilio.Insights.V2OutboundPhoneNumberReport.AnsweringMachineDetection? = nil
        ) {
            self.handle = handle
            self.totalCalls = totalCalls
            self.callAnswerScore = callAnswerScore
            self.callsByDeviceType = callsByDeviceType
            self.answerRateDeviceType = answerRateDeviceType
            self.callStatePercentage = callStatePercentage
            self.blockedCallsByCarrier = blockedCallsByCarrier
            self.silentCallsPercentage = silentCallsPercentage
            self.shortDurationCallsPercentage = shortDurationCallsPercentage
            self.longDurationCallsPercentage = longDurationCallsPercentage
            self.potentialRobocallsPercentage = potentialRobocallsPercentage
            self.answeringMachineDetection = answeringMachineDetection
        }
    }
}

extension Twilio.Insights.V2OutboundPhoneNumberReport {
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

extension Twilio.Insights.V2OutboundPhoneNumberReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnsweringMachineDetection: Hashable, Sendable, JSON.Coded {
        public var totalCalls: Int64?
        public var answeredByHumanPercentage: Double?
        public var answeredByMachinePercentage: Double?

        public init(totalCalls: Int64? = nil, answeredByHumanPercentage: Double? = nil, answeredByMachinePercentage: Double? = nil) {
            self.totalCalls = totalCalls
            self.answeredByHumanPercentage = answeredByHumanPercentage
            self.answeredByMachinePercentage = answeredByMachinePercentage
        }
    }
}
