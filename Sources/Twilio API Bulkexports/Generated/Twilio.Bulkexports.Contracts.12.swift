public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1 {
    public struct Export: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let resourceType: String
    }
}

extension Twilio.Bulkexports.Path.V1 {
    public func export(_ resourceType: String) -> Twilio.Bulkexports.Path.V1.Export { .init(contract: contract, resourceType: resourceType) }
}

extension Twilio.Bulkexports.Path.V1.Export {
    public func get() async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.Export { try await self.contract.v1.exports.get(resourceType: self.resourceType) }
}
