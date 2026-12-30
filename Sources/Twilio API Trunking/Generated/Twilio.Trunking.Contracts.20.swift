public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct OriginationUrl: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
        package let sid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public func originationUrl(_ sid: String) -> Twilio.Trunking.Path.V1.Trunk.OriginationUrl { .init(contract: contract, trunkSid: trunkSid, sid: sid) }
}

extension Twilio.Trunking.Path.V1.Trunk.OriginationUrl {
    public func get() async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl { try await self.contract.v1.trunks.originationUrls.get(trunkSid: self.trunkSid, sid: self.sid) }

    public func update(
        weight: Int64? = nil,
        priority: Int64? = nil,
        enabled: Bool? = nil,
        friendlyName: String? = nil,
        sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl {
        try await self.contract.v1.trunks.originationUrls.update(
            trunkSid: self.trunkSid,
            sid: self.sid,
            TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Update(weight: weight, priority: priority, enabled: enabled, friendlyName: friendlyName, sipUrl: sipUrl)
        )
    }

    public func delete() async throws(Twilio.Trunking.Failure) { try await self.contract.v1.trunks.originationUrls.delete(trunkSid: self.trunkSid, sid: self.sid) }
}
