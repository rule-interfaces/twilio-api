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

extension TwilioContracts2.Accounts.SIP {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IpAccessControlLists: IpAccessControlLists.Interface, Sendable {
        public protocol Interface {
            var ipAddresses: TwilioContracts2.Accounts.SIP.IpAccessControlLists.IpAddresses { get }
            func get(accountSid: String, ipAccessControlListSid: String) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList
            func update(
                accountSid: String,
                ipAccessControlListSid: String,
                _ request: TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Update
            ) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList
            func delete(accountSid: String, ipAccessControlListSid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                _ query: TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.IpAccessControlLists.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Create) async throws(Twilio.Failure) -> Twilio.SipIpAccessControlList
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists: HTTP.Interface {}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists.json"
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/IpAccessControlLists"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request {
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

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SIP.IpAccessControlLists.Reply {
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
        public var ipAccessControlLists: [Twilio.SipIpAccessControlList]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ipAccessControlLists: [Twilio.SipIpAccessControlList]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.ipAccessControlLists = ipAccessControlLists
        }
    }
}
