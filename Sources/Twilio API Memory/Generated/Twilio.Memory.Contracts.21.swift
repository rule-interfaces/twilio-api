public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1 {
    public struct Stores: Sendable {
        package let contract: TwilioMemoryContracts.API
    }
}

extension Twilio.Memory.Path.V1 {
    public var stores: Twilio.Memory.Path.V1.Stores { .init(contract: contract) }
}
