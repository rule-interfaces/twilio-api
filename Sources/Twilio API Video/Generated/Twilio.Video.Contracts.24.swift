public import Coder
public import IETF_RFC_3339
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Recordings: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var recordings: Twilio.Video.Path.V1.Recordings { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.Recordings {
    public func list(
        status: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.Status? = nil,
        sourceSid: String? = nil,
        groupingSid: [String]? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        mediaType: TwilioVideoContracts.API.V1.Recordings.Request.ListQuery.MediaType? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Recordings.Reply.List {
        try await self.contract.v1.recordings.list(
            TwilioVideoContracts.API.V1.Recordings.Request.ListQuery(
                status: status,
                sourceSid: sourceSid,
                groupingSid: groupingSid,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                mediaType: mediaType,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
