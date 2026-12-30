public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CreateEmbeddedRegistrationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("regulationId")
        public var regulationId: String
        @Named("regulationVersion")
        public var regulationVersion: Int64
        @Named("friendlyName")
        public var friendlyName: String
        public var status: String
        @Named("embeddedSession")
        public var embeddedSession: Twilio.Numbers.V1EmbeddedSession
        public var data: JSON
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("statusNotificationEmail")
        public var statusNotificationEmail: Coder::Coder.Text<Email::Email.Address>?
        @Named("statusCallbackUrl")
        public var statusCallbackUrl: String?
        public var comments: String?

        public init(
            id: String,
            regulationId: String,
            regulationVersion: Int64,
            friendlyName: String,
            status: String,
            embeddedSession: Twilio.Numbers.V1EmbeddedSession,
            data: JSON,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusNotificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            statusCallbackUrl: String? = nil,
            comments: String? = nil
        ) {
            self.id = id
            self.regulationId = regulationId
            self.regulationVersion = regulationVersion
            self.friendlyName = friendlyName
            self.status = status
            self.embeddedSession = embeddedSession
            self.data = data
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.statusNotificationEmail = statusNotificationEmail
            self.statusCallbackUrl = statusCallbackUrl
            self.comments = comments
        }
    }
}
