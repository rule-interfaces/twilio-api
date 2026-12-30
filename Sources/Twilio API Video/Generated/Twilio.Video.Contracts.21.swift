public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct CompositionHooks: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var compositionHooks: Twilio.Video.Path.V1.CompositionHooks { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.CompositionHooks {
    public func list(
        enabled: Bool? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.CompositionHooks.Reply.List {
        try await self.contract.v1.compositionHooks.list(
            TwilioVideoContracts.API.V1.CompositionHooks.Request.ListQuery(
                enabled: enabled,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                friendlyName: friendlyName,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        friendlyName: String,
        enabled: Bool? = nil,
        videoLayout: [String: String]? = nil,
        audioSources: [String]? = nil,
        audioSourcesExcluded: [String]? = nil,
        resolution: String? = nil,
        format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.Format? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.StatusCallbackMethod? = nil,
        trim: Bool? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook {
        try await self.contract.v1.compositionHooks.create(
            TwilioVideoContracts.API.V1.CompositionHooks.Request.Create(
                friendlyName: friendlyName,
                enabled: enabled,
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
