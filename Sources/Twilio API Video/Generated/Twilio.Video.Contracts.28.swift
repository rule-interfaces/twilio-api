public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Composition: Sendable {
        package let contract: TwilioVideoContracts.API
        package let sid: String
    }
}

extension Twilio.Video.Path.V1 {
    public func composition(_ sid: String) -> Twilio.Video.Path.V1.Composition { .init(contract: contract, sid: sid) }
}

extension Twilio.Video.Path.V1.Composition {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.Composition { try await self.contract.v1.compositions.get(sid: self.sid) }

    public func delete() async throws(Twilio.Video.Failure) { try await self.contract.v1.compositions.delete(sid: self.sid) }
}
