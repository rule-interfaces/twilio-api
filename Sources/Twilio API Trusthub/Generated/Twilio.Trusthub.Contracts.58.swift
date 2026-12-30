public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public struct EntityAssignments: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let customerProfileSid: String
    }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile {
    public var entityAssignments: Twilio.Trusthub.Path.V1.CustomerProfile.EntityAssignments { .init(contract: contract, customerProfileSid: customerProfileSid) }
}

extension Twilio.Trusthub.Path.V1.CustomerProfile.EntityAssignments {
    public func list(
        objectType: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Reply.List {
        try await self.contract.v1.customerProfiles.entityAssignments.list(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.ListQuery(objectType: objectType, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(objectSid: String) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.CustomerProfileEntityAssignment {
        try await self.contract.v1.customerProfiles.entityAssignments.create(
            customerProfileSid: self.customerProfileSid,
            TwilioTrusthubContracts.API.V1.CustomerProfiles.EntityAssignments.Request.Create(objectSid: objectSid)
        )
    }
}
