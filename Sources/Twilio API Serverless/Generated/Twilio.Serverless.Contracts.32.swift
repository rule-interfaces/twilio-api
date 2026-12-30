public import Coder
public import IETF_RFC_3339
public import Twilio_API_Serverless_Types

extension Twilio.Serverless.Path.V1.Service.Environment {
    public struct Logs: Sendable {
        package let contract: TwilioServerlessContracts.API
        package let serviceSid: String
        package let environmentSid: String
    }
}

extension Twilio.Serverless.Path.V1.Service.Environment {
    public var logs: Twilio.Serverless.Path.V1.Service.Environment.Logs { .init(contract: contract, serviceSid: serviceSid, environmentSid: environmentSid) }
}

extension Twilio.Serverless.Path.V1.Service.Environment.Logs {
    public func list(
        functionSid: String? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Environments.Logs.Reply.List {
        try await self.contract.v1.services.environments.logs.list(
            serviceSid: self.serviceSid,
            environmentSid: self.environmentSid,
            TwilioServerlessContracts.API.V1.Services.Environments.Logs.Request.ListQuery(
                functionSid: functionSid,
                startDate: startDate,
                endDate: endDate,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
