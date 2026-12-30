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
    public struct Compositions: Compositions.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.Composition
            func delete(sid: String) async throws(Twilio.Video.Failure)
            func list(_ query: TwilioVideoContracts.API.V1.Compositions.Request.ListQuery) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Compositions.Reply.List
            func create(_ request: TwilioVideoContracts.API.V1.Compositions.Request.Create) async throws(Twilio.Video.Failure) -> Twilio.Video.Composition
        }
    }
}

extension TwilioVideoContracts.API.V1.Compositions: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Compositions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Compositions"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Compositions"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Compositions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Compositions"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Compositions.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Compositions"
        HTTP.Body.form(TwilioVideoContracts.API.V1.Compositions.Request.Create.self)
    }
}

extension TwilioVideoContracts.API.V1.Compositions {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Compositions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Compositions.Request.ListQuery.Status?
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("RoomSid")
        public var roomSid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioVideoContracts.API.V1.Compositions.Request.ListQuery.Status? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            roomSid: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.roomSid = roomSid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("RoomSid")
        public var roomSid: String
        @Named("VideoLayout")
        public var videoLayout: [String: String]?
        @Named("AudioSources")
        public var audioSources: [String]?
        @Named("AudioSourcesExcluded")
        public var audioSourcesExcluded: [String]?
        @Named("Resolution")
        public var resolution: String?
        @Named("Format")
        public var format: TwilioVideoContracts.API.V1.Compositions.Request.Create.Format?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVideoContracts.API.V1.Compositions.Request.Create.StatusCallbackMethod?
        @Named("Trim")
        public var trim: Bool?

        public init(
            roomSid: String,
            videoLayout: [String: String]? = nil,
            audioSources: [String]? = nil,
            audioSourcesExcluded: [String]? = nil,
            resolution: String? = nil,
            format: TwilioVideoContracts.API.V1.Compositions.Request.Create.Format? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVideoContracts.API.V1.Compositions.Request.Create.StatusCallbackMethod? = nil,
            trim: Bool? = nil
        ) {
            self.roomSid = roomSid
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

extension TwilioVideoContracts.API.V1.Compositions {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Compositions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var compositions: [Twilio.Video.Composition]?
        public var meta: TwilioVideoContracts.API.V1.Compositions.Reply.List.Meta?

        public init(compositions: [Twilio.Video.Composition]? = nil, meta: TwilioVideoContracts.API.V1.Compositions.Reply.List.Meta? = nil) {
            self.compositions = compositions
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Compositions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case completed
        case deleted
        case failed
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Reply.List {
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

extension TwilioVideoContracts.API.V1.Compositions.Request.Create.Format {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Compositions.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Compositions.Request.Create {
    public enum Format: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case mp4
        case webm
    }
}

extension TwilioVideoContracts.API.V1.Compositions.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
