public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CredentialListMappings: CredentialListMappings.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, domainSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthRegistrationsCredentialListMapping
            func delete(accountSid: String, domainSid: String, sid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                domainSid: String,
                _ query: TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Reply.List
            func create(
                accountSid: String,
                domainSid: String,
                _ request: TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.SipDomainSipAuthRegistrationsCredentialListMapping
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings: HTTP.Interface {}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        \.domainSid
        "Auth/Registrations/CredentialListMappings.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        \.domainSid
        "Auth/Registrations/CredentialListMappings.json"
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        \.domainSid
        "Auth/Registrations/CredentialListMappings"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/Domains"
        \.domainSid
        "Auth/Registrations/CredentialListMappings"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CredentialListSid")
        public var credentialListSid: String

        public init(credentialListSid: String) {
            self.credentialListSid = credentialListSid
        }
    }
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SIP.Domains.Auth.Registrations.CredentialListMappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var start: Int64?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var contents: [Twilio.SipDomainSipAuthRegistrationsCredentialListMapping]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            contents: [Twilio.SipDomainSipAuthRegistrationsCredentialListMapping]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.contents = contents
        }
    }
}
