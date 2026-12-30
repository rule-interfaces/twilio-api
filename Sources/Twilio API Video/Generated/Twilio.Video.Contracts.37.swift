public import Twilio_API_Video_Types

extension Twilio.Video.Path.V1.Room.Participant {
    public struct PublishedTracks: Sendable {
        package let contract: TwilioVideoContracts.API
        package let roomSid: String
        package let participantSid: String
    }
}

extension Twilio.Video.Path.V1.Room.Participant {
    public var publishedTracks: Twilio.Video.Path.V1.Room.Participant.PublishedTracks { .init(contract: contract, roomSid: roomSid, participantSid: participantSid) }
}

extension Twilio.Video.Path.V1.Room.Participant.PublishedTracks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Video.Failure) -> TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Reply.List {
        try await self.contract.v1.rooms.participants.publishedTracks.list(
            roomSid: self.roomSid,
            participantSid: self.participantSid,
            TwilioVideoContracts.API.V1.Rooms.Participants.PublishedTracks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
