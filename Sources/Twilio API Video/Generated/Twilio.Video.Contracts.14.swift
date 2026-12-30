public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Video_Types

extension TwilioVideoContracts.API.V1.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcriptions: Transcriptions.Interface, Sendable {
        public protocol Interface {
            func get(roomSid: String, ttid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions
            func update(roomSid: String, ttid: String, _ request: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions
            func list(
                roomSid: String,
                _ query: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.ListQuery
            ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply.List
            func create(roomSid: String, _ request: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Create) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Transcriptions"
        \.ttid
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        "Transcriptions"
        \.ttid
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Transcriptions"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        "Transcriptions"
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Create.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update.Status?
        @Named("Configuration")
        public var configuration: [String: String]?

        public init(status: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update.Status? = nil, configuration: [String: String]? = nil) {
            self.status = status
            self.configuration = configuration
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request {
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

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Configuration")
        public var configuration: [String: String]?

        public init(configuration: [String: String]? = nil) {
            self.configuration = configuration
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var transcriptions: [Twilio.Video.RoomTranscriptions]?
        public var meta: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply.List.Meta?

        public init(transcriptions: [Twilio.Video.RoomTranscriptions]? = nil, meta: TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply.List.Meta? = nil) {
            self.transcriptions = transcriptions
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case started
        case stopped
        case failed
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply.List {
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
