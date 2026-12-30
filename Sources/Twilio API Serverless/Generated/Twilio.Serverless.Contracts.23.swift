public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service {
    public struct Functions: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service {
    public var functions: Twilio.Serverless.Path.V1.Service.Functions { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Serverless.Path.V1.Service.Functions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Functions.Reply.List {
        try await self.contract.v1.services.functions.list(
            serviceSid: self.serviceSid,
            TwilioServerlessContracts.API.V1.Services.Functions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(friendlyName: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceFunction {
        try await self.contract.v1.services.functions.create(serviceSid: self.serviceSid, TwilioServerlessContracts.API.V1.Services.Functions.Request.Create(friendlyName: friendlyName))
    }
}
