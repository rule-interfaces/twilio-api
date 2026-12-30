public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct IpAccessControlList: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
        package let sid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public func ipAccessControlList(_ sid: String) -> Twilio.Trunking.Path.V1.Trunk.IpAccessControlList { .init(contract: contract, trunkSid: trunkSid, sid: sid) }
}

extension Twilio.Trunking.Path.V1.Trunk.IpAccessControlList {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkIpAccessControlList {
        try await self.contract.v1.trunks.ipAccessControlLists.get(trunkSid: self.trunkSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Trunking.Failure) { try await self.contract.v1.trunks.ipAccessControlLists.delete(trunkSid: self.trunkSid, sid: self.sid) }
}
