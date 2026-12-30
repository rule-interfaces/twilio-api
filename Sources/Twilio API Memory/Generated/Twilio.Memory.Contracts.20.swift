public import Twilio_API_Memory_Types

extension Twilio.Memory.Path {
    public struct V1: Sendable {
        package let contract: TwilioMemoryContracts.API
    }
}

extension Twilio.Memory.Path {
    public var v1: Twilio.Memory.Path.V1 { .init(contract: contract) }
}
