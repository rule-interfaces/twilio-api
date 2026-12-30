public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_IAM_Types

extension TwilioIAMContracts.API.V1.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OAuthApps: OAuthApps.Interface, Sendable {
        public protocol Interface {
            func update(sid: String, _ request: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update) async throws(Twilio.IAM.Failure) -> Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse
            func delete(sid: String) async throws(Twilio.IAM.Failure)
            func create(_ request: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create) async throws(Twilio.IAM.Failure) -> Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse
        }
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps: HTTP.Interface {}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/Account/OAuthApps"
        \.sid
        HTTP.Body.json(TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update.self)
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Account/OAuthApps"
        \.sid
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Account/OAuthApps"
        HTTP.Body.json(TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create.self)
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps {
    public enum Request {}
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var friendlyName: String?
        public var description: String?
        public var policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update.Policy?
        public var accessTokenTtl: Int64?

        public init(
            type: String? = nil,
            friendlyName: String? = nil,
            description: String? = nil,
            policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update.Policy? = nil,
            accessTokenTtl: Int64? = nil
        ) {
            self.type = type
            self.friendlyName = friendlyName
            self.description = description
            self.policy = policy
            self.accessTokenTtl = accessTokenTtl
        }
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var friendlyName: String?
        public var ownerSid: String?
        public var description: String?
        public var clientSid: String?
        public var tokenEndpointAuthMethod: String?
        public var policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create.Policy?
        public var accessTokenTtl: Int64?

        public init(
            type: String? = nil,
            friendlyName: String? = nil,
            ownerSid: String? = nil,
            description: String? = nil,
            clientSid: String? = nil,
            tokenEndpointAuthMethod: String? = nil,
            policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create.Policy? = nil,
            accessTokenTtl: Int64? = nil
        ) {
            self.type = type
            self.friendlyName = friendlyName
            self.ownerSid = ownerSid
            self.description = description
            self.clientSid = clientSid
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.policy = policy
            self.accessTokenTtl = accessTokenTtl
        }
    }
}

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Update {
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

extension TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create {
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
