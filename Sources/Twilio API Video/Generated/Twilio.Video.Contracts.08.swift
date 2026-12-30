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

extension TwilioVideoContracts.API.V1.Rooms.Participants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublishedTracks: PublishedTracks.Interface, Sendable {
        public protocol Interface {
            func get(roomSid: String, participantSid: String, sid: String) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomParticipantPublishedTrack
            func list(
                roomSid: String,
                participantSid: String,
                _ query: TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Request.ListQuery
            ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply.List
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks: HTTP.Interface {}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        "PublishedTracks"
        \.sid
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Rooms"
        \.roomSid
        "Participants"
        \.participantSid
        "PublishedTracks"
        HTTP.Query.form(TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Request.ListQuery.self)
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks {
    public enum Request {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Request {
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

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks {
    public enum Reply {}
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var publishedTracks: [Twilio.Video.RoomParticipantPublishedTrack]?
        public var meta: TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply.List.Meta?

        public init(publishedTracks: [Twilio.Video.RoomParticipantPublishedTrack]? = nil, meta: TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply.List.Meta? = nil) {
            self.publishedTracks = publishedTracks
            self.meta = meta
        }
    }
}

extension TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply.List {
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
