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

extension TwilioVideoContracts.API.V1.Rooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            var publishedTracks: TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks { get }
            var subscribeRules: TwilioVideoContracts.API.V1.Rooms.Participants.SubscribeRules { get }
            var subscribedTracks: TwilioVideoContracts.API.V1.Rooms.Participants.SubscribedTracks { get }
            func list(
                roomSid: String,
                _ query: TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery
            ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.Reply.List
            func get(roomSid: String, participantSid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipant
            func update(
                roomSid: String,
                participantSid: String,
                _ request: TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update
            ) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipant
            func anonymize(roomSid: String, participantSid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantAnonymize
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        HTTP.Body.form(TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Anonymize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        "Anonymize"
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery.Status?
        @Named("Identity")
        public var identity: String?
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
            status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery.Status? = nil,
            identity: String? = nil,
            dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.identity = identity
            self.dateCreatedAfter = dateCreatedAfter
            self.dateCreatedBefore = dateCreatedBefore
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update.Status?

        public init(status: TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update.Status? = nil) {
            self.status = status
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var participants: [Twilio.Video.RoomParticipant]?
        public var meta: TwilioVideoContracts.API.V1.Rooms.Participants.Reply.List.Meta?

        public init(participants: [Twilio.Video.RoomParticipant]? = nil, meta: TwilioVideoContracts.API.V1.Rooms.Participants.Reply.List.Meta? = nil) {
            self.participants = participants
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connected
        case disconnected
        case reconnecting
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Reply.List {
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

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case connected
        case disconnected
        case reconnecting
    }
}
