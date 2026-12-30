public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct IpRecord: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let sid: String
    }
}

extension Twilio.Voice.Path.V1 {
    public func ipRecord(_ sid: String) -> Twilio.Voice.Path.V1.IpRecord { .init(contract: contract, sid: sid) }
}

extension Twilio.Voice.Path.V1.IpRecord {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.IpRecord { try await self.contract.v1.ipRecords.get(sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Voice.Failure) -> Twilio.Voice.IpRecord {
        try await self.contract.v1.ipRecords.update(sid: self.sid, TwilioVoiceContracts.API.V1.IpRecords.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.ipRecords.delete(sid: self.sid) }
}
