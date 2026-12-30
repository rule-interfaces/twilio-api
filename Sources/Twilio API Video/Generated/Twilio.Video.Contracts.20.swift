public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Compositions: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var compositions: Twilio.Video.Path.V1.Compositions { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.Compositions {
    public func list(
        status: TwilioVideoContracts.API.V1.Compositions.Request.ListQuery.Status? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        roomSid: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Compositions.Reply.List {
        try await self.contract.v1.compositions.list(
            TwilioVideoContracts.API.V1.Compositions.Request.ListQuery(
                status: status,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                roomSid: roomSid,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        roomSid: String,
        videoLayout: [String: String]? = nil,
        audioSources: [String]? = nil,
        audioSourcesExcluded: [String]? = nil,
        resolution: String? = nil,
        format: TwilioVideoContracts.API.V1.Compositions.Request.Create.Format? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioVideoContracts.API.V1.Compositions.Request.Create.StatusCallbackMethod? = nil,
        trim: Bool? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.Composition {
        try await self.contract.v1.compositions.create(
            TwilioVideoContracts.API.V1.Compositions.Request.Create(
                roomSid: roomSid,
                videoLayout: videoLayout,
                audioSources: audioSources,
                audioSourcesExcluded: audioSourcesExcluded,
                resolution: resolution,
                format: format,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                trim: trim
            )
        )
    }
}
