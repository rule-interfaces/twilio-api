public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1.CompositionSettings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionSettings
            func create(_ request: TwilioVideoContracts.API.V1.CompositionSettings.Default.Request.Create) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionSettings
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionSettings.Default: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.CompositionSettings.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CompositionSettings/Default"
    }
}

extension TwilioVideoContracts.API.V1.CompositionSettings.Default.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CompositionSettings/Default"
        HTTP.Body.form(TwilioVideoContracts.API.V1.CompositionSettings.Default.Request.Create.self)
    }
}

extension TwilioVideoContracts.API.V1.CompositionSettings.Default {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.CompositionSettings.Default.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("AwsCredentialsSid")
        public var awsCredentialsSid: String?
        @Named("EncryptionKeySid")
        public var encryptionKeySid: String?
        @Named("AwsS3Url")
        public var awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("AwsStorageEnabled")
        public var awsStorageEnabled: Bool?
        @Named("EncryptionEnabled")
        public var encryptionEnabled: Bool?

        public init(
            friendlyName: String,
            awsCredentialsSid: String? = nil,
            encryptionKeySid: String? = nil,
            awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            awsStorageEnabled: Bool? = nil,
            encryptionEnabled: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.awsCredentialsSid = awsCredentialsSid
            self.encryptionKeySid = encryptionKeySid
            self.awsS3Url = awsS3Url
            self.awsStorageEnabled = awsStorageEnabled
            self.encryptionEnabled = encryptionEnabled
        }
    }
}
