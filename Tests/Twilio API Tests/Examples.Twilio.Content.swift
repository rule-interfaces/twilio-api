import Twilio_API_Content

extension Examples {
    static let content: [String: Reading] = [
        "content_v1 content.v1.content.approval_create": reading(Twilio.Content.ContentApprovalCreate.self),
        "content_v1 content.v1.content.approval_fetch": reading(Twilio.Content.ContentApprovalFetch.self),
        "content_v1 content.v1.content": reading(Twilio.Content.Content.self),
        "content_v1 content.v1.content_and_approvals": reading(Twilio.Content.ContentAndApprovals.self),
        "content_v1 content.v1.legacy_content": reading(Twilio.Content.LegacyContent.self),
        "content_v2 content.v1.content": reading(Twilio.Content.V2ContentV1Content.self),
        "content_v2 content.v1.content_and_approvals": reading(Twilio.Content.V2ContentV1ContentAndApprovals.self),
    ]
}
