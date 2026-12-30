public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Function {
    public struct Versions: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let functionSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Function {
    public var versions: Twilio.Serverless.Path.V1.Service.Function.Versions { .init(contract: contract, serviceSid: serviceSid, functionSid: functionSid) }
}

extension Twilio.Serverless.Path.V1.Service.Function.Versions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Functions.Versions.Reply.List {
        try await self.contract.v1.services.functions.versions.list(
            serviceSid: self.serviceSid,
            functionSid: self.functionSid,
            TwilioServerlessContracts.API.V1.Services.Functions.Versions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
