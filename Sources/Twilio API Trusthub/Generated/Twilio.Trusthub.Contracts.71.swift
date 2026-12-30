public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct EntityAssignments: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public var entityAssignments: Twilio.Trusthub.Path.V1.TrustProduct.EntityAssignments { .init(contract: contract, trustProductSid: trustProductSid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.EntityAssignments {
    public func list(
        objectType: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Reply.List {
        try await self.contract.v1.trustProducts.entityAssignments.list(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Request.ListQuery(objectType: objectType, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(objectSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEntityAssignment {
        try await self.contract.v1.trustProducts.entityAssignments.create(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.EntityAssignments.Request.Create(objectSid: objectSid)
        )
    }
}
