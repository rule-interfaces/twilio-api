public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct NetworkAccessProfiles: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var networkAccessProfiles: Twilio.Supersim.Path.V1.NetworkAccessProfiles { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.NetworkAccessProfiles {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply.List {
        try await self.contract.v1.networkAccessProfiles.list(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(uniqueName: String? = nil, networks: [String]? = nil) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile {
        try await self.contract.v1.networkAccessProfiles.create(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Create(uniqueName: uniqueName, networks: networks))
    }
}
