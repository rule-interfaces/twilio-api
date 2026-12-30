import Twilio_API_Video

extension Examples {
    static let video: [String: Reading] = [
        "video_v1 video.v1.composition": reading(Twilio.Video.Composition.self),
        "video_v1 video.v1.composition_hook": reading(Twilio.Video.CompositionHook.self),
        "video_v1 video.v1.composition_settings": reading(Twilio.Video.CompositionSettings.self),
        "video_v1 video.v1.recording": reading(Twilio.Video.Recording.self),
        "video_v1 video.v1.recording_settings": reading(Twilio.Video.RecordingSettings.self),
        "video_v1 video.v1.room": reading(Twilio.Video.Room.self),
        "video_v1 video.v1.room.room_participant": reading(Twilio.Video.RoomParticipant.self),
        "video_v1 video.v1.room.room_participant.room_participant_anonymize": reading(Twilio.Video.RoomParticipantAnonymize.self),
        "video_v1 video.v1.room.room_participant.room_participant_published_track": reading(Twilio.Video.RoomParticipantPublishedTrack.self),
        "video_v1 video.v1.room.room_participant.room_participant_subscribe_rule": reading(Twilio.Video.RoomParticipantSubscribeRule.self),
        "video_v1 video.v1.room.room_participant.room_participant_subscribed_track": reading(Twilio.Video.RoomParticipantSubscribedTrack.self),
        "video_v1 video.v1.room.room_recording": reading(Twilio.Video.RoomRecording.self),
        "video_v1 video.v1.room.room_recording_rule": reading(Twilio.Video.RoomRecordingRule.self),
        "video_v1 video.v1.room.room_transcriptions": reading(Twilio.Video.RoomTranscriptions.self),
    ]
}
