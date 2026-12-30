public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1.ContentStep.ApprovalRequests {
    public struct Whatsapp: Sendable {
        package let contract: TwilioContentContracts.API
        package let contentSid: String
    }
}

extension Twilio.Content.Path.V1.ContentStep.ApprovalRequests {
    public var whatsapp: Twilio.Content.Path.V1.ContentStep.ApprovalRequests.Whatsapp { .init(contract: contract, contentSid: contentSid) }
}

extension Twilio.Content.Path.V1.ContentStep.ApprovalRequests.Whatsapp {
    public func create(name: String, category: String, sendTtlSeconds: Int64? = nil, bidAmount: Int32? = nil) async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalCreate {
        try await self.contract.v1.content.approvalRequests.whatsapp.create(
            contentSid: self.contentSid,
            TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Create(name: name, category: category, sendTtlSeconds: sendTtlSeconds, bidAmount: bidAmount)
        )
    }

    public func update(bidAmount: Int32) async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalCreate {
        try await self.contract.v1.content.approvalRequests.whatsapp.update(
            contentSid: self.contentSid,
            TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Update(bidAmount: bidAmount)
        )
    }
}
