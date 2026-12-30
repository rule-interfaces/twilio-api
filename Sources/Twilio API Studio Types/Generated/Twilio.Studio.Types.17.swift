public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2Flow: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var authorSid: String?
        public var friendlyName: String?
        public var definition: JSON?
        public var status: Twilio.Studio.V2Flow.Status?
        public var revision: Int64?
        public var commitMessage: String?
        public var valid: Bool?
        public var errors: [JSON]?
        public var warnings: [JSON]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            authorSid: String? = nil,
            friendlyName: String? = nil,
            definition: JSON? = nil,
            status: Twilio.Studio.V2Flow.Status? = nil,
            revision: Int64? = nil,
            commitMessage: String? = nil,
            valid: Bool? = nil,
            errors: [JSON]? = nil,
            warnings: [JSON]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.authorSid = authorSid
            self.friendlyName = friendlyName
            self.definition = definition
            self.status = status
            self.revision = revision
            self.commitMessage = commitMessage
            self.valid = valid
            self.errors = errors
            self.warnings = warnings
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.webhookUrl = webhookUrl
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Studio.V2Flow.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "published": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .published: "published"
        case .other(let value): value
        }
    }
}

extension Twilio.Studio.V2Flow {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case other(String)
    }
}
