public import Coder
public import IETF_RFC_3339
public import Twilio_API_Content_Types

extension Twilio.Content.Path.V2 {
    public struct Content: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path.V2 {
    public var content: Twilio.Content.Path.V2.Content { .init(contract: contract) }
}

extension Twilio.Content.Path.V2.Content {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        sortByDate: String? = nil,
        sortByContentName: String? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        contentName: String? = nil,
        content: String? = nil,
        language: [String]? = nil,
        contentType: [String]? = nil,
        channelEligibility: [String]? = nil
    ) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V2.Content.Reply.List {
        try await self.contract.v2.content.list(
            TwilioContentContracts.API.V2.Content.Request.ListQuery(
                pageSize: pageSize,
                page: page,
                pageToken: pageToken,
                sortByDate: sortByDate,
                sortByContentName: sortByContentName,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                contentName: contentName,
                content: content,
                language: language,
                contentType: contentType,
                channelEligibility: channelEligibility
            )
        )
    }
}
