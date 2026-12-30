public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Recording: Sendable {
        package let contract: TwilioVideoContracts.API
        package let sid: String
    }
}

extension Twilio.Video.Path.V1 {
    public func recording(_ sid: String) -> Twilio.Video.Path.V1.Recording { .init(contract: contract, sid: sid) }
}

extension Twilio.Video.Path.V1.Recording {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.Recording { try await self.contract.v1.recordings.get(sid: self.sid) }

    public func delete() async throws(Twilio.Video.Failure) { try await self.contract.v1.recordings.delete(sid: self.sid) }
}
