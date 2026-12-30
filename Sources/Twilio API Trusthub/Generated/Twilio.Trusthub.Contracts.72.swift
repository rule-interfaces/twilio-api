public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct Evaluations: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public var evaluations: Twilio.Trusthub.Path.V1.TrustProduct.Evaluations { .init(contract: contract, trustProductSid: trustProductSid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.Evaluations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Reply.List {
        try await self.contract.v1.trustProducts.evaluations.list(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(policySid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEvaluation {
        try await self.contract.v1.trustProducts.evaluations.create(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.Evaluations.Request.Create(policySid: policySid)
        )
    }
}
