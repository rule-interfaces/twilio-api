public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioServerlessContracts.API
    }
}

extension Twilio.Serverless.Path.V1 {
    public var services: Twilio.Serverless.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Serverless.Path.V1.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioServerlessContracts.API.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(uniqueName: String, friendlyName: String, includeCredentials: Bool? = nil, uiEditable: Bool? = nil) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.Service {
        try await self.contract.v1.services.create(
            TwilioServerlessContracts.API.V1.Services.Request.Create(uniqueName: uniqueName, friendlyName: friendlyName, includeCredentials: includeCredentials, uiEditable: uiEditable)
        )
    }
}
