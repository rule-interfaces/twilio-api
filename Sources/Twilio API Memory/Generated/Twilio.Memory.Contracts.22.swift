public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1 {
    public struct ControlPlane: Sendable {
        package let contract: TwilioMemoryContracts.API
    }
}

extension Twilio.Memory.Path.V1 {
    public var controlPlane: Twilio.Memory.Path.V1.ControlPlane { .init(contract: contract) }
}
