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
    public struct Rooms: Rooms.Interface, Sendable {
        public protocol Interface {
            var participants: TwilioVideoContracts.API.V1.Rooms.Participants { get }
            var recordings: TwilioVideoContracts.API.V1.Rooms.Recordings { get }
            var recordingRules: TwilioVideoContracts.API.V1.Rooms.RecordingRules { get }
            var transcriptions: TwilioVideoContracts.API.V1.Rooms.Transcriptions { get }
            func list(_ query: TwilioVideoContracts.API.V1.Rooms.Request.ListQuery) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Reply.List
            func create(_ request: TwilioVideoContracts.API.V1.Rooms.Request.Create) async throws(Twilio.Video.Failure) -> Twilio.Video.Room
            func get(roomSid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.Room
            func update(roomSid: String, _ request: TwilioVideoContracts.API.V1.Rooms.Request.Update) async throws(Twilio.Video.Failure) -> Twilio.Video.Room
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Rooms.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.Request.Create.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.Request.Update.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Rooms.Request.ListQuery.Status?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("DateCreatedAfter")
        public var dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreatedBefore")
        public var dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioVideoContracts.API.V1.Rooms.Request.ListQuery.Status? = nil,
            uniqueName: String? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.uniqueName = uniqueName
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("EnableTurn")
        public var enableTurn: Bool?
        @Named("Type")
        public var type: TwilioVideoContracts.API.V1.Rooms.Request.Create.TypeValue?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioVideoContracts.API.V1.Rooms.Request.Create.StatusCallbackMethod?
        @Named("MaxParticipants")
        public var maxParticipants: Int64?
        @Named("RecordParticipantsOnConnect")
        public var recordParticipantsOnConnect: Bool?
        @Named("TranscribeParticipantsOnConnect")
        public var transcribeParticipantsOnConnect: Bool?
        @Named("VideoCodecs")
        public var videoCodecs: [TwilioVideoContracts.API.V1.Rooms.Request.Create.VideoCodecs]?
        @Named("MediaRegion")
        public var mediaRegion: String?
        @Named("RecordingRules")
        public var recordingRules: [String: String]?
        @Named("TranscriptionsConfiguration")
        public var transcriptionsConfiguration: [String: String]?
        @Named("AudioOnly")
        public var audioOnly: Bool?
        @Named("MaxParticipantDuration")
        public var maxParticipantDuration: Int64?
        @Named("EmptyRoomTimeout")
        public var emptyRoomTimeout: Int64?
        @Named("UnusedRoomTimeout")
        public var unusedRoomTimeout: Int64?
        @Named("LargeRoom")
        public var largeRoom: Bool?

        public init(
            enableTurn: Bool? = nil,
            type: TwilioVideoContracts.API.V1.Rooms.Request.Create.TypeValue? = nil,
            uniqueName: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioVideoContracts.API.V1.Rooms.Request.Create.StatusCallbackMethod? = nil,
            maxParticipants: Int64? = nil,
            recordParticipantsOnConnect: Bool? = nil,
            transcribeParticipantsOnConnect: Bool? = nil,
            videoCodecs: [TwilioVideoContracts.API.V1.Rooms.Request.Create.VideoCodecs]? = nil,
            mediaRegion: String? = nil,
            recordingRules: [String: String]? = nil,
            transcriptionsConfiguration: [String: String]? = nil,
            audioOnly: Bool? = nil,
            maxParticipantDuration: Int64? = nil,
            emptyRoomTimeout: Int64? = nil,
            unusedRoomTimeout: Int64? = nil,
            largeRoom: Bool? = nil
        ) {
            self.enableTurn = enableTurn
            self.type = type
            self.uniqueName = uniqueName
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.maxParticipants = maxParticipants
            self.recordParticipantsOnConnect = recordParticipantsOnConnect
            self.transcribeParticipantsOnConnect = transcribeParticipantsOnConnect
            self.videoCodecs = videoCodecs
            self.mediaRegion = mediaRegion
            self.recordingRules = recordingRules
            self.transcriptionsConfiguration = transcriptionsConfiguration
            self.audioOnly = audioOnly
            self.maxParticipantDuration = maxParticipantDuration
            self.emptyRoomTimeout = emptyRoomTimeout
            self.unusedRoomTimeout = unusedRoomTimeout
            self.largeRoom = largeRoom
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Rooms.Request.Update.Status

        public init(status: TwilioVideoContracts.API.V1.Rooms.Request.Update.Status) {
            self.status = status
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Rooms.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var rooms: [Twilio.Video.Room]?
        public var meta: TwilioVideoContracts.API.V1.Rooms.Reply.List.Meta?

        public init(rooms: [Twilio.Video.Room]? = nil, meta: TwilioVideoContracts.API.V1.Rooms.Reply.List.Meta? = nil) {
            self.rooms = rooms
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in-progress"
        case completed
        case failed
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Reply.List {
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

extension TwilioVideoContracts.API.V1.Rooms.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Create.VideoCodecs {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case group
        case go
        case peerToPeer = "peer-to-peer"
        case groupSmall = "group-small"
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Create {
    public enum VideoCodecs: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case vp8 = "VP8"
        case h264 = "H264"
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in-progress"
        case completed
        case failed
    }
}
