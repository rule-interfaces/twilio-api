public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room {
    public struct Transcriptions: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
    }
}

extension Twilio.Video.Path.V1.Room {
    public var transcriptions: Twilio.Video.Path.V1.Room.Transcriptions { .init(contract: contract, roomSid: roomSid) }
}

extension Twilio.Video.Path.V1.Room.Transcriptions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Transcriptions.Reply.List {
        try await self.contract.v1.rooms.transcriptions.list(
            roomSid: self.roomSid,
            TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(configuration: [String: String]? = nil) async throws(Twilio.Video.Failure) -> Twilio.Video.RoomTranscriptions {
        try await self.contract.v1.rooms.transcriptions.create(roomSid: self.roomSid, TwilioVideoContracts.API.V1.Rooms.Transcriptions.Request.Create(configuration: configuration))
    }
}
