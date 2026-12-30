public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1 {
    public struct Trunk: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1 {
    public func trunk(_ trunkSid: String) -> Twilio.Trunking.Path.V1.Trunk { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk { try await self.contract.v1.trunks.get(trunkSid: self.trunkSid) }

    public func update(
        friendlyName: String? = nil,
        domainName: String? = nil,
        disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.DisasterRecoveryMethod? = nil,
        transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferMode? = nil,
        secure: Bool? = nil,
        cnamLookupEnabled: Bool? = nil,
        transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferCallerId? = nil
    ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk {
        try await self.contract.v1.trunks.update(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.Request.Update(
                friendlyName: friendlyName,
                domainName: domainName,
                disasterRecoveryUrl: disasterRecoveryUrl,
                disasterRecoveryMethod: disasterRecoveryMethod,
                transferMode: transferMode,
                secure: secure,
                cnamLookupEnabled: cnamLookupEnabled,
                transferCallerId: transferCallerId
            )
        )
    }

    public func delete() async throws(Twilio.Trunking.Failure) { try await self.contract.v1.trunks.delete(trunkSid: self.trunkSid) }
}
