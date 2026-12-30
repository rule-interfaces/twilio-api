import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemoryRetrievalResponse: Hashable, Sendable, JSON.Coded {
        public var observations: [Twilio.Memory.RecallObservationInfo]
        public var summaries: [Twilio.Memory.RecallSummaryInfo]
        public var communications: [Twilio.Memory.Communication]
        public var meta: Twilio.Memory.MemoryRetrievalResponse.Meta

        public init(
            observations: [Twilio.Memory.RecallObservationInfo],
            summaries: [Twilio.Memory.RecallSummaryInfo],
            communications: [Twilio.Memory.Communication],
            meta: Twilio.Memory.MemoryRetrievalResponse.Meta
        ) {
            self.observations = observations
            self.summaries = summaries
            self.communications = communications
            self.meta = meta
        }
    }
}

extension Twilio.Memory.MemoryRetrievalResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        @Named("queryTime")
        public var queryTime: Int64

        public init(queryTime: Int64) {
            self.queryTime = queryTime
        }
    }
}
