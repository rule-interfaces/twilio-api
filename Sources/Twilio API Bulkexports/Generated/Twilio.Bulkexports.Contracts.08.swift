public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path {
    public struct V1: Sendable {
        package let contract: TwilioBulkexportsContracts.API
    }
}

extension Twilio.Bulkexports.Path {
    public var v1: Twilio.Bulkexports.Path.V1 { .init(contract: contract) }
}
