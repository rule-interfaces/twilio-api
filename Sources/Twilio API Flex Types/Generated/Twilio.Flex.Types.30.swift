public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2FlexUser: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var instanceSid: String?
        public var userSid: String?
        public var flexUserSid: String?
        public var workerSid: String?
        public var workspaceSid: String?
        public var flexTeamSid: String?
        public var username: String?
        public var email: String?
        public var locale: String?
        public var roles: [String]?
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            instanceSid: String? = nil,
            userSid: String? = nil,
            flexUserSid: String? = nil,
            workerSid: String? = nil,
            workspaceSid: String? = nil,
            flexTeamSid: String? = nil,
            username: String? = nil,
            email: String? = nil,
            locale: String? = nil,
            roles: [String]? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.instanceSid = instanceSid
            self.userSid = userSid
            self.flexUserSid = flexUserSid
            self.workerSid = workerSid
            self.workspaceSid = workspaceSid
            self.flexTeamSid = flexTeamSid
            self.username = username
            self.email = email
            self.locale = locale
            self.roles = roles
            self.createdDate = createdDate
            self.updatedDate = updatedDate
            self.version = version
            self.url = url
        }
    }
}
