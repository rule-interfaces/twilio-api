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

extension TwilioContracts2.Accounts.SMS {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShortCodes: ShortCodes.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.ShortCode
            func update(accountSid: String, sid: String, _ request: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update) async throws(Twilio.Failure) -> Twilio.ShortCode
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.SMS.ShortCodes.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SMS.ShortCodes.Reply.List
        }
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes: HTTP.Interface {}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SMS/ShortCodes"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SMS/ShortCodes"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SMS/ShortCodes.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SMS.ShortCodes.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ApiVersion")
        public var apiVersion: String?
        @Named("SmsUrl")
        public var smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsMethod")
        public var smsMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsMethod?
        @Named("SmsFallbackUrl")
        public var smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("SmsFallbackMethod")
        public var smsFallbackMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsFallbackMethod?

        public init(
            friendlyName: String? = nil,
            apiVersion: String? = nil,
            smsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsMethod? = nil,
            smsFallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            smsFallbackMethod: TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsFallbackMethod? = nil
        ) {
            self.friendlyName = friendlyName
            self.apiVersion = apiVersion
            self.smsUrl = smsUrl
            self.smsMethod = smsMethod
            self.smsFallbackUrl = smsFallbackUrl
            self.smsFallbackMethod = smsFallbackMethod
        }
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ShortCode")
        public var shortCode: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, shortCode: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.shortCode = shortCode
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Reply {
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
        public var shortCodes: [Twilio.ShortCode]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            shortCodes: [Twilio.ShortCode]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.shortCodes = shortCodes
        }
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update.SmsFallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update {
    public enum SmsMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.SMS.ShortCodes.Request.Update {
    public enum SmsFallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
