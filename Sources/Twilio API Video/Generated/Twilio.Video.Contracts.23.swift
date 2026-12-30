public import Coder
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.CompositionSettings {
    public struct Default: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1.CompositionSettings {
    public var `default`: Twilio.Video.Path.V1.CompositionSettings.Default { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.CompositionSettings.Default {
    public func get() async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionSettings { try await self.contract.v1.compositionSettings.`default`.get() }

    public func create(
        friendlyName: String,
        awsCredentialsSid: String? = nil,
        encryptionKeySid: String? = nil,
        awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        awsStorageEnabled: Bool? = nil,
        encryptionEnabled: Bool? = nil
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionSettings {
        try await self.contract.v1.compositionSettings.`default`.create(
            TwilioVideoContracts.API.V1.CompositionSettings.Default.Request.Create(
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
