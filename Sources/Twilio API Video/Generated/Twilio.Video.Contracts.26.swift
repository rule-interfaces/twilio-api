public import Coder
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.RecordingSettings {
    public struct Default: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1.RecordingSettings {
    public var `default`: Twilio.Video.Path.V1.RecordingSettings.Default { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.RecordingSettings.Default {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.RecordingSettings { try await self.contract.v1.recordingSettings.`default`.get() }

    public func create(
        friendlyName: String,
        awsCredentialsSid: String? = nil,
        encryptionKeySid: String? = nil,
        awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        awsStorageEnabled: Bool? = nil,
        encryptionEnabled: Bool? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.RecordingSettings {
        try await self.contract.v1.recordingSettings.`default`.create(
            TwilioVideoContracts.API.V1.RecordingSettings.Default.Request.Create(
                friendlyName: friendlyName,
                awsCredentialsSid: awsCredentialsSid,
                encryptionKeySid: encryptionKeySid,
                awsS3Url: awsS3Url,
                awsStorageEnabled: awsStorageEnabled,
                encryptionEnabled: encryptionEnabled
            )
        )
    }
}
