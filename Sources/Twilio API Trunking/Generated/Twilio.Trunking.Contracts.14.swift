public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct IpAccessControlLists: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public var ipAccessControlLists: Twilio.Trunking.Path.V1.Trunk.IpAccessControlLists { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk.IpAccessControlLists {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Reply.List {
        try await self.contract.v1.trunks.ipAccessControlLists.list(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(ipAccessControlListSid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkIpAccessControlList {
        try await self.contract.v1.trunks.ipAccessControlLists.create(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists.Request.Create(ipAccessControlListSid: ipAccessControlListSid)
        )
    }
}
