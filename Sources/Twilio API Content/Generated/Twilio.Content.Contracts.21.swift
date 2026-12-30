public import Coder
public import IETF_RFC_3339
public import Twilio_API_Content_Types

extension Twilio.Content.Path.V2 {
    public struct ContentAndApprovals: Sendable {
        package let contract: TwilioContentContracts.API
    }
}

extension Twilio.Content.Path.V2 {
    public var contentAndApprovals: Twilio.Content.Path.V2.ContentAndApprovals { .init(contract: contract) }
}

extension Twilio.Content.Path.V2.ContentAndApprovals {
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
    ) async throws(Twilio.Content.Failure) -> TwilioContentContracts.API.V2.ContentAndApprovals.Reply.List {
        try await self.contract.v2.contentAndApprovals.list(
            TwilioContentContracts.API.V2.ContentAndApprovals.Request.ListQuery(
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
