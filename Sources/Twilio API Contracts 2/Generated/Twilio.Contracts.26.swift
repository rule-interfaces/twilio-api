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

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpAddresses: IpAddresses.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, ipAccessControlListSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress
            func update(
                accountSid: String,
                ipAccessControlListSid: String,
                sid: String,
                _ request: TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Update
            ) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress
            func delete(accountSid: String, ipAccessControlListSid: String, sid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                ipAccessControlListSid: String,
                _ query: TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Reply.List
            func create(
                accountSid: String,
                ipAccessControlListSid: String,
                _ request: TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlListSipIpAddress
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses: HTTP.Interface {}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        \.ipAccessControlListSid
        "IpAddresses.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        \.ipAccessControlListSid
        "IpAddresses.json"
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        \.ipAccessControlListSid
        "IpAddresses"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        \.ipAccessControlListSid
        "IpAddresses"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        \.ipAccessControlListSid
        "IpAddresses"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request {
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

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("IpAddress")
        public var ipAddress: String
        @Named("CidrPrefixLength")
        public var cidrPrefixLength: Int64?

        public init(friendlyName: String, ipAddress: String, cidrPrefixLength: Int64? = nil) {
            self.friendlyName = friendlyName
            self.ipAddress = ipAddress
            self.cidrPrefixLength = cidrPrefixLength
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("IpAddress")
        public var ipAddress: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("CidrPrefixLength")
        public var cidrPrefixLength: Int64?

        public init(ipAddress: String? = nil, friendlyName: String? = nil, cidrPrefixLength: Int64? = nil) {
            self.ipAddress = ipAddress
            self.friendlyName = friendlyName
            self.cidrPrefixLength = cidrPrefixLength
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses.Reply {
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
        public var ipAddresses: [Twilio.SipIpAccessControlListSipIpAddress]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipAddresses: [Twilio.SipIpAccessControlListSipIpAddress]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.ipAddresses = ipAddresses
        }
    }
}
