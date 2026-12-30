public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummaryCrelayInterruptions: Hashable, Sendable, JSON.Coded {
        public var customerToAgent: Int64?
        public var agentToCustomer: Int64?

        public init(customerToAgent: Int64? = nil, agentToCustomer: Int64? = nil) {
            self.customerToAgent = customerToAgent
            self.agentToCustomer = agentToCustomer
        }
    }
}
