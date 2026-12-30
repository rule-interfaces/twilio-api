public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct Recording: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public var recording: Twilio.Trunking.Path.V1.Trunk.Recording { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk.Recording {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkRecording { try await self.contract.v1.trunks.recording.get(trunkSid: self.trunkSid) }

    public func update(
        mode: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Mode? = nil,
        trim: TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update.Trim? = nil
    ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkRecording {
        try await self.contract.v1.trunks.recording.update(trunkSid: self.trunkSid, TwilioTrunkingContracts.API.V1.Trunks.Recording.Request.Update(mode: mode, trim: trim))
    }
}
