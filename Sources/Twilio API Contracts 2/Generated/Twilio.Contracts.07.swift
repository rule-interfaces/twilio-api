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

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OutgoingCallerIds: OutgoingCallerIds.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.OutgoingCallerId
            func update(accountSid: String, sid: String, _ request: TwilioContracts2.Accounts.OutgoingCallerIds.Request.Update) async throws(Twilio.Failure) -> Twilio.OutgoingCallerId
            func delete(accountSid: String, sid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.OutgoingCallerIds.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.OutgoingCallerIds.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create) async throws(Twilio.Failure) -> Twilio.ValidationRequest
        }
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds: HTTP.Interface {}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "OutgoingCallerIds"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "OutgoingCallerIds"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.OutgoingCallerIds.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "OutgoingCallerIds"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "OutgoingCallerIds.json"
        HTTP.Query.form(TwilioContracts2.Accounts.OutgoingCallerIds.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "OutgoingCallerIds.json"
        HTTP.Body.form(TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds {
    public enum Request {}
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(phoneNumber: String? = nil, friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.phoneNumber = phoneNumber
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PhoneNumber")
        public var phoneNumber: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("CallDelay")
        public var callDelay: Int64?
        @Named("Extension")
        public var `extension`: String?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create.StatusCallbackMethod?

        public init(
            phoneNumber: String,
            friendlyName: String? = nil,
            callDelay: Int64? = nil,
            extension: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create.StatusCallbackMethod? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.friendlyName = friendlyName
            self.callDelay = callDelay
            self.`extension` = `extension`
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
        }
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Reply {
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
        public var outgoingCallerIds: [Twilio.OutgoingCallerId]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            outgoingCallerIds: [Twilio.OutgoingCallerId]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.outgoingCallerIds = outgoingCallerIds
        }
    }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.OutgoingCallerIds.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
