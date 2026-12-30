public import Coder
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct CompositionHook: Sendable {
        package let contract: TwilioVideoContracts.API
        package let sid: String
    }
}

extension Twilio.Video.Path.V1 {
    public func compositionHook(_ sid: String) -> Twilio.Video.Path.V1.CompositionHook { .init(contract: contract, sid: sid) }
}

extension Twilio.Video.Path.V1.CompositionHook {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook { try await self.contract.v1.compositionHooks.get(sid: self.sid) }

    public func update(
        friendlyName: String,
        enabled: Bool? = nil,
        videoLayout: [String: String]? = nil,
        audioSources: [String]? = nil,
        audioSourcesExcluded: [String]? = nil,
        trim: Bool? = nil,
        format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.Format? = nil,
        resolution: String? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.StatusCallbackMethod? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook {
        try await self.contract.v1.compositionHooks.update(
            sid: self.sid,
            TwilioVideoContracts.API.V1.CompositionHooks.Request.Update(
                friendlyName: friendlyName,
                enabled: enabled,
                videoLayout: videoLayout,
                audioSources: audioSources,
                audioSourcesExcluded: audioSourcesExcluded,
                trim: trim,
                format: format,
                resolution: resolution,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod
            )
        )
    }

    public func delete() async throws(Twilio.Video.Failure) { try await self.contract.v1.compositionHooks.delete(sid: self.sid) }
}
