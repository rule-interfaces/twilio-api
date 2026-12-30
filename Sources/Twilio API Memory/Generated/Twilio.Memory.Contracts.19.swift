public import Twilio_API_Memory_Types

extension Twilio.Memory {
    public struct Path: Sendable {
        package let contract: TwilioMemoryContracts.API

        public init(_ api: TwilioMemoryContracts.API) { contract = api }
    }
}
