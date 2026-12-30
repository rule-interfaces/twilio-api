public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1 {
    public struct Exports: Sendable {
        package let contract: TwilioBulkexportsContracts.API
    }
}

extension Twilio.Bulkexports.Path.V1 {
    public var exports: Twilio.Bulkexports.Path.V1.Exports { .init(contract: contract) }
}
