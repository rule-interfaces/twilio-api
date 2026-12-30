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

extension TwilioContracts2.Accounts.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triggers: Triggers.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.UsageTrigger
            func update(accountSid: String, sid: String, _ request: TwilioContracts2.Accounts.Usage.Triggers.Request.Update) async throws(Twilio.Failure) -> Twilio.UsageTrigger
            func delete(accountSid: String, sid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Usage.Triggers.Reply.List
            func create(accountSid: String, _ request: TwilioContracts2.Accounts.Usage.Triggers.Request.Create) async throws(Twilio.Failure) -> Twilio.UsageTrigger
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers: HTTP.Interface {}

extension TwilioContracts2.Accounts.Usage.Triggers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Triggers"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Triggers"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.Usage.Triggers.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Triggers"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Triggers.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Usage/Triggers.json"
        HTTP.Body.form(TwilioContracts2.Accounts.Usage.Triggers.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("CallbackMethod")
        public var callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Update.CallbackMethod?
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(
            callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Update.CallbackMethod? = nil,
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil
        ) {
            self.callbackMethod = callbackMethod
            self.callbackUrl = callbackUrl
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Recurring")
        public var recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.Recurring?
        @Named("TriggerBy")
        public var triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.TriggerBy?
        @Named("UsageCategory")
        public var usageCategory: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.Recurring? = nil,
            triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.TriggerBy? = nil,
            usageCategory: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.recurring = recurring
            self.triggerBy = triggerBy
            self.usageCategory = usageCategory
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CallbackUrl")
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("TriggerValue")
        public var triggerValue: String
        @Named("UsageCategory")
        public var usageCategory: String
        @Named("CallbackMethod")
        public var callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.CallbackMethod?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Recurring")
        public var recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.Recurring?
        @Named("TriggerBy")
        public var triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.TriggerBy?

        public init(
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            triggerValue: String,
            usageCategory: String,
            callbackMethod: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.CallbackMethod? = nil,
            friendlyName: String? = nil,
            recurring: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.Recurring? = nil,
            triggerBy: TwilioContracts2.Accounts.Usage.Triggers.Request.Create.TriggerBy? = nil
        ) {
            self.callbackUrl = callbackUrl
            self.triggerValue = triggerValue
            self.usageCategory = usageCategory
            self.callbackMethod = callbackMethod
            self.friendlyName = friendlyName
            self.recurring = recurring
            self.triggerBy = triggerBy
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Usage.Triggers.Reply {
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
        public var usageTriggers: [Twilio.UsageTrigger]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            usageTriggers: [Twilio.UsageTrigger]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.usageTriggers = usageTriggers
        }
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Update.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Update {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.Recurring {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery.TriggerBy {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery {
    public enum Recurring: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case monthly
        case yearly
        case alltime
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.ListQuery {
    public enum TriggerBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case count
        case usage
        case price
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create.CallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create.Recurring {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create.TriggerBy {
    public var description: String { rawValue }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create {
    public enum CallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create {
    public enum Recurring: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case monthly
        case yearly
        case alltime
    }
}

extension TwilioContracts2.Accounts.Usage.Triggers.Request.Create {
    public enum TriggerBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case count
        case usage
        case price
    }
}
