public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.IAM {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountVendorOauthAppCreateUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var sid: String?
        public var friendlyName: String?
        public var description: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: String?
        public var creatorSid: String?
        public var secret: String?
        public var status: String?
        public var policy: Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse.Policy?
        public var accessTokenTtl: Int64?

        public init(
            type: String? = nil,
            sid: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil,
            creatorSid: String? = nil,
            secret: String? = nil,
            status: String? = nil,
            policy: Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse.Policy? = nil,
            accessTokenTtl: Int64? = nil
        ) {
            self.type = type
            self.sid = sid
            self.friendlyName = friendlyName
            self.description = description
            self.dateCreated = dateCreated
            self.createdBy = createdBy
            self.creatorSid = creatorSid
            self.secret = secret
            self.status = status
            self.policy = policy
            self.accessTokenTtl = accessTokenTtl
        }
    }
}

extension Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var allow: [String]?
        public var deny: [String]?

        public init(allow: [String]? = nil, deny: [String]? = nil) {
            self.allow = allow
            self.deny = deny
        }
    }
}
