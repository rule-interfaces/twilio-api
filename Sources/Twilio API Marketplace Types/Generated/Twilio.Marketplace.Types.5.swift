public import JSON
public import JSON_Macros

extension Twilio.Marketplace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstalledAddOnUsage: Hashable, Sendable, JSON.Coded {
        public var billableItems: [Twilio.Marketplace.InstalledAddOnUsage.BillableItems]
        public var totalSubmitted: Double?

        public init(billableItems: [Twilio.Marketplace.InstalledAddOnUsage.BillableItems], totalSubmitted: Double? = nil) {
            self.billableItems = billableItems
            self.totalSubmitted = totalSubmitted
        }
    }
}

extension Twilio.Marketplace.InstalledAddOnUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableItems: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var sid: String
        public var submitted: Bool?

        public init(quantity: Double, sid: String, submitted: Bool? = nil) {
            self.quantity = quantity
            self.sid = sid
            self.submitted = submitted
        }
    }
}
