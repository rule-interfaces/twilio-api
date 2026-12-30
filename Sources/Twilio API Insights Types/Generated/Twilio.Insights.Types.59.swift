public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StirShaken: Hashable, Sendable, JSON.Coded {
        public var callCount: Twilio.Insights.StirShaken.CallCount?
        public var percentage: Twilio.Insights.StirShaken.Percentage?
        public var answerRate: Twilio.Insights.StirShaken.AnswerRate?

        public init(callCount: Twilio.Insights.StirShaken.CallCount? = nil, percentage: Twilio.Insights.StirShaken.Percentage? = nil, answerRate: Twilio.Insights.StirShaken.AnswerRate? = nil) {
            self.callCount = callCount
            self.percentage = percentage
            self.answerRate = answerRate
        }
    }
}

extension Twilio.Insights.StirShaken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallCount: Hashable, Sendable, JSON.Coded {
        public var stshA: Int64?
        public var stshB: Int64?
        public var stshC: Int64?

        public init(stshA: Int64? = nil, stshB: Int64? = nil, stshC: Int64? = nil) {
            self.stshA = stshA
            self.stshB = stshB
            self.stshC = stshC
        }
    }
}

extension Twilio.Insights.StirShaken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Percentage: Hashable, Sendable, JSON.Coded {
        public var stshA: Double?
        public var stshB: Double?
        public var stshC: Double?

        public init(stshA: Double? = nil, stshB: Double? = nil, stshC: Double? = nil) {
            self.stshA = stshA
            self.stshB = stshB
            self.stshC = stshC
        }
    }
}

extension Twilio.Insights.StirShaken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnswerRate: Hashable, Sendable, JSON.Coded {
        public var stshA: Double?
        public var stshB: Double?
        public var stshC: Double?

        public init(stshA: Double? = nil, stshB: Double? = nil, stshC: Double? = nil) {
            self.stshA = stshA
            self.stshB = stshB
            self.stshC = stshC
        }
    }
}
