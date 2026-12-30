public import Twilio_API_Trunking_Types

extension Twilio.Trunking.Path.V1.Trunk {
    public struct CredentialLists: Sendable {
        package let contract: TwilioTrunkingContracts.API
        package let trunkSid: String
    }
}

extension Twilio.Trunking.Path.V1.Trunk {
    public var credentialLists: Twilio.Trunking.Path.V1.Trunk.CredentialLists { .init(contract: contract, trunkSid: trunkSid) }
}

extension Twilio.Trunking.Path.V1.Trunk.CredentialLists {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply.List {
        try await self.contract.v1.trunks.credentialLists.list(
            trunkSid: self.trunkSid,
            TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(credentialListSid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkCredentialList {
        try await self.contract.v1.trunks.credentialLists.create(trunkSid: self.trunkSid, TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.Create(credentialListSid: credentialListSid))
    }
}
