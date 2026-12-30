public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CompositionHooks: CompositionHooks.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook
            func update(sid: String, _ request: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook
            func delete(sid: String) async throws(Twilio.Video.Failure)
            func list(_ query: TwilioVideoContracts.API.V1.CompositionHooks.Request.ListQuery) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.CompositionHooks.Reply.List
            func create(_ request: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create) async throws(Twilio.Video.Failure) -> Twilio.Video.CompositionHook
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.CompositionHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CompositionHooks"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CompositionHooks"
        \.sid
        HTTP.Body.form(TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.self)
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/CompositionHooks"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/CompositionHooks"
        HTTP.Query.form(TwilioVideoContracts.API.V1.CompositionHooks.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/CompositionHooks"
        HTTP.Body.form(TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.self)
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Enabled")
        public var enabled: Bool?
        @Named("VideoLayout")
        public var videoLayout: [String: String]?
        @Named("AudioSources")
        public var audioSources: [String]?
        @Named("AudioSourcesExcluded")
        public var audioSourcesExcluded: [String]?
        @Named("Trim")
        public var trim: Bool?
        @Named("Format")
        public var format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.Format?
        @Named("Resolution")
        public var resolution: String?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.StatusCallbackMethod?

        public init(
            friendlyName: String,
            enabled: Bool? = nil,
            videoLayout: [String: String]? = nil,
            audioSources: [String]? = nil,
            audioSourcesExcluded: [String]? = nil,
            trim: Bool? = nil,
            format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.Format? = nil,
            resolution: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.StatusCallbackMethod? = nil
        ) {
            self.friendlyName = friendlyName
            self.enabled = enabled
            self.videoLayout = videoLayout
            self.audioSources = audioSources
            self.audioSourcesExcluded = audioSourcesExcluded
            self.trim = trim
            self.format = format
            self.resolution = resolution
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Enabled")
        public var enabled: Bool?
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            enabled: Bool? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            friendlyName: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.enabled = enabled
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Enabled")
        public var enabled: Bool?
        @Named("VideoLayout")
        public var videoLayout: [String: String]?
        @Named("AudioSources")
        public var audioSources: [String]?
        @Named("AudioSourcesExcluded")
        public var audioSourcesExcluded: [String]?
        @Named("Resolution")
        public var resolution: String?
        @Named("Format")
        public var format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.Format?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.StatusCallbackMethod?
        @Named("Trim")
        public var trim: Bool?

        public init(
            friendlyName: String,
            enabled: Bool? = nil,
            videoLayout: [String: String]? = nil,
            audioSources: [String]? = nil,
            audioSourcesExcluded: [String]? = nil,
            resolution: String? = nil,
            format: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.Format? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.StatusCallbackMethod? = nil,
            trim: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.enabled = enabled
            self.videoLayout = videoLayout
            self.audioSources = audioSources
            self.audioSourcesExcluded = audioSourcesExcluded
            self.resolution = resolution
            self.format = format
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.trim = trim
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var compositionHooks: [Twilio.Video.CompositionHook]?
        public var meta: TwilioVideoContracts.API.V1.CompositionHooks.Reply.List.Meta?

        public init(compositionHooks: [Twilio.Video.CompositionHook]? = nil, meta: TwilioVideoContracts.API.V1.CompositionHooks.Reply.List.Meta? = nil) {
            self.compositionHooks = compositionHooks
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.Format {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Update {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mp4
        case webm
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.Format {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Create {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mp4
        case webm
    }
}

extension TwilioVideoContracts.API.V1.CompositionHooks.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
