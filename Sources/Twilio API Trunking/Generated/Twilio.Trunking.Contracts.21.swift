public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct PhoneNumber: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
        package let sid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public func phoneNumber(_ sid: String) -> Twilio.Trunking.Path.V1.Trunk.PhoneNumber { .init(contract: contract, trunkSid: trunkSid, sid: sid) }
}

extension Twilio.Trunking.Path.V1.Trunk.PhoneNumber {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkPhoneNumber { try await self.contract.v1.trunks.phoneNumbers.get(trunkSid: self.trunkSid, sid: self.sid) }

    public func delete() async throws(Twilio.Trunking.Failure) { try await self.contract.v1.trunks.phoneNumbers.delete(trunkSid: self.trunkSid, sid: self.sid) }
}
