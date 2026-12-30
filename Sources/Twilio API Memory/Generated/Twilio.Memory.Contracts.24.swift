public import Twilio_API_Memory_Types

extension Twilio.Memory.Path.V1.ControlPlane {
    public struct Operations: Sendable {
        package let contract: TwilioMemoryContracts.API
    }
}

extension Twilio.Memory.Path.V1.ControlPlane {
    public var operations: Twilio.Memory.Path.V1.ControlPlane.Operations { .init(contract: contract) }
}
