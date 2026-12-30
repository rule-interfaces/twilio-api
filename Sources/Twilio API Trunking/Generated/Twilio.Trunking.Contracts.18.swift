public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct CredentialList: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
        package let sid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public func credentialList(_ sid: String) -> Twilio.Trunking.Path.V1.Trunk.CredentialList { .init(contract: contract, trunkSid: trunkSid, sid: sid) }
}

extension Twilio.Trunking.Path.V1.Trunk.CredentialList {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkCredentialList { try await self.contract.v1.trunks.credentialLists.get(trunkSid: self.trunkSid, sid: self.sid) }

    public func delete() async throws(Twilio.Trunking.Failure) { try await self.contract.v1.trunks.credentialLists.delete(trunkSid: self.trunkSid, sid: self.sid) }
}
