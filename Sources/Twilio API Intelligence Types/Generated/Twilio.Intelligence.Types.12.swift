public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var autoRedaction: Bool?
        public var mediaRedaction: Bool?
        public var autoTranscribe: Bool?
        public var dataLogging: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var friendlyName: String?
        public var languageCode: String?
        public var sid: String?
        public var uniqueName: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var webhookUrl: String?
        public var webhookHttpMethod: Twilio.Intelligence.Service.WebhookHttpMethod?
        public var readOnlyAttachedOperatorSids: [String]?
        public var version: Int64?
        public var encryptionCredentialSid: String?

        public init(
            accountSid: String? = nil,
            autoRedaction: Bool? = nil,
            mediaRedaction: Bool? = nil,
            autoTranscribe: Bool? = nil,
            dataLogging: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            languageCode: String? = nil,
            sid: String? = nil,
            uniqueName: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhookUrl: String? = nil,
            webhookHttpMethod: Twilio.Intelligence.Service.WebhookHttpMethod? = nil,
            readOnlyAttachedOperatorSids: [String]? = nil,
            version: Int64? = nil,
            encryptionCredentialSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.autoRedaction = autoRedaction
            self.mediaRedaction = mediaRedaction
            self.autoTranscribe = autoTranscribe
            self.dataLogging = dataLogging
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.friendlyName = friendlyName
            self.languageCode = languageCode
            self.sid = sid
            self.uniqueName = uniqueName
            self.url = url
            self.webhookUrl = webhookUrl
            self.webhookHttpMethod = webhookHttpMethod
            self.readOnlyAttachedOperatorSids = readOnlyAttachedOperatorSids
            self.version = version
            self.encryptionCredentialSid = encryptionCredentialSid
        }
    }
}

extension Twilio.Intelligence.Service.WebhookHttpMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "NULL": .null
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .null: "NULL"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.Service {
    public enum WebhookHttpMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case null
        case other(String)
    }
}
