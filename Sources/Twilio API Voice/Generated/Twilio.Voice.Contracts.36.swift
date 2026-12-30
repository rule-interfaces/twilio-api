public import Twilio_API_Voice_Types

extension Twilio.Voice.Path.V1 {
    public struct SourceIpMapping: Sendable {
        package let contract: TwilioVoiceContracts.API
        package let sid: String
    }
}

extension Twilio.Voice.Path.V1 {
    public func sourceIpMapping(_ sid: String) -> Twilio.Voice.Path.V1.SourceIpMapping { .init(contract: contract, sid: sid) }
}

extension Twilio.Voice.Path.V1.SourceIpMapping {
    public func get() async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping { try await self.contract.v1.sourceIpMappings.get(sid: self.sid) }

    public func update(sipDomainSid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.SourceIpMapping {
        try await self.contract.v1.sourceIpMappings.update(sid: self.sid, TwilioVoiceContracts.API.V1.SourceIpMappings.Request.Update(sipDomainSid: sipDomainSid))
    }

    public func delete() async throws(Twilio.Voice.Failure) { try await self.contract.v1.sourceIpMappings.delete(sid: self.sid) }
}
