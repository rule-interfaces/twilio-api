public import Twilio_API_Content_Types

extension Twilio.Content.Path.V1.ContentStep {
    public struct ApprovalRequests: Sendable {
        package let contract: TwilioContentContracts.API
        package let contentSid: String
    }
}

extension Twilio.Content.Path.V1.ContentStep {
    public var approvalRequests: Twilio.Content.Path.V1.ContentStep.ApprovalRequests { .init(contract: contract, contentSid: contentSid) }
}

extension Twilio.Content.Path.V1.ContentStep.ApprovalRequests {
    public func get() async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalFetch { try await self.contract.v1.content.approvalRequests.get(contentSid: self.contentSid) }
}
