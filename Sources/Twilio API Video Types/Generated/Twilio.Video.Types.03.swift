public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionSettings: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var friendlyName: String?
        public var awsCredentialsSid: String?
        public var awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var awsStorageEnabled: Bool?
        public var encryptionKeySid: String?
        public var encryptionEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            friendlyName: String? = nil,
            awsCredentialsSid: String? = nil,
            awsS3Url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            awsStorageEnabled: Bool? = nil,
            encryptionKeySid: String? = nil,
            encryptionEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.awsCredentialsSid = awsCredentialsSid
            self.awsS3Url = awsS3Url
            self.awsStorageEnabled = awsStorageEnabled
            self.encryptionKeySid = encryptionKeySid
            self.encryptionEnabled = encryptionEnabled
            self.url = url
        }
    }
}
