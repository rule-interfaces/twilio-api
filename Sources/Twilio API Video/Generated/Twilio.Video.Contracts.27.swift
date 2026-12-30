public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1 {
    public struct Rooms: Sendable {
        package let contract: TwilioVideoContracts.API
    }
}

extension Twilio.Video.Path.V1 {
    public var rooms: Twilio.Video.Path.V1.Rooms { .init(contract: contract) }
}

extension Twilio.Video.Path.V1.Rooms {
    public func list(
        status: TwilioVideoContracts.API.V1.Rooms.Request.ListQuery.Status? = nil,
        uniqueName: String? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Reply.List {
        try await self.contract.v1.rooms.list(
            TwilioVideoContracts.API.V1.Rooms.Request.ListQuery(
                status: status,
                uniqueName: uniqueName,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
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
    ) async throws(Twilio.Video.Failure) -> Twilio.Video.Room {
        try await self.contract.v1.rooms.create(
            TwilioVideoContracts.API.V1.Rooms.Request.Create(
                enableTurn: enableTurn,
                type: type,
                uniqueName: uniqueName,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                maxParticipants: maxParticipants,
                recordParticipantsOnConnect: recordParticipantsOnConnect,
                transcribeParticipantsOnConnect: transcribeParticipantsOnConnect,
                videoCodecs: videoCodecs,
                mediaRegion: mediaRegion,
                recordingRules: recordingRules,
                transcriptionsConfiguration: transcriptionsConfiguration,
                audioOnly: audioOnly,
                maxParticipantDuration: maxParticipantDuration,
                emptyRoomTimeout: emptyRoomTimeout,
                unusedRoomTimeout: unusedRoomTimeout,
                largeRoom: largeRoom
            )
        )
    }
}
