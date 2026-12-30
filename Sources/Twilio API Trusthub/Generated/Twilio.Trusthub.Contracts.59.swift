public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct Evaluations: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public var evaluations: Twilio.Trusthub.Path.V1.CustomerProfile.Evaluations { .init(contract: contract, customerProfileSid: customerProfileSid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.Evaluations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Reply.List {
        try await self.contract.v1.customerProfiles.evaluations.list(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(policySid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEvaluation {
        try await self.contract.v1.customerProfiles.evaluations.create(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.Evaluations.Request.Create(policySid: policySid)
        )
    }
}
