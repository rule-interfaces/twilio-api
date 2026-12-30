public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1 {
    public struct Store: Sendable {
        package let contract: TwilioMemoryContracts.API
        package let storeId: String
    }
}

extension Twilio.Memory.Path.V1 {
    public func store(_ storeId: String) -> Twilio.Memory.Path.V1.Store { .init(contract: contract, storeId: storeId) }
}
