public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Exports {
    public struct Jobs: Sendable {
        package let contract: TwilioBulkexportsContracts.API
    }
}

extension Twilio.Bulkexports.Path.V1.Exports {
    public var jobs: Twilio.Bulkexports.Path.V1.Exports.Jobs { .init(contract: contract) }
}
