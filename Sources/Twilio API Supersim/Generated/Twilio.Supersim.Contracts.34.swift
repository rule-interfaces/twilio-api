public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1.NetworkAccessProfile {
    public struct Networks: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let networkAccessProfileSid: String
    }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfile {
    public var networks: Twilio.Supersim.Path.V1.NetworkAccessProfile.Networks { .init(contract: contract, networkAccessProfileSid: networkAccessProfileSid) }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfile.Networks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Reply.List {
        try await self.contract.v1.networkAccessProfiles.networks.list(
            networkAccessProfileSid: self.networkAccessProfileSid,
            TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(network: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfileNetwork {
        try await self.contract.v1.networkAccessProfiles.networks.create(
            networkAccessProfileSid: self.networkAccessProfileSid,
            TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks.Request.Create(network: network)
        )
    }
}
