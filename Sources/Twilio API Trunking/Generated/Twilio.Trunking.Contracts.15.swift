public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct OriginationUrls: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public var originationUrls: Twilio.Trunking.Path.V1.Trunk.OriginationUrls { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk.OriginationUrls {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Reply.List {
        try await self.contract.v1.trunks.originationUrls.list(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        weight: Int64,
        priority: Int64,
        enabled: Bool,
        friendlyName: String,
        sipUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
    ) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkOriginationUrl {
        try await self.contract.v1.trunks.originationUrls.create(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls.Request.Create(weight: weight, priority: priority, enabled: enabled, friendlyName: friendlyName, sipUrl: sipUrl)
        )
    }
}
