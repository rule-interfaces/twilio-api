public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Conference: Hashable, Sendable, JSON.Coded {
        public var conferenceSid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var durationSeconds: Int64?
        public var connectDurationSeconds: Int64?
        public var status: Twilio.Insights.V1Conference.Status?
        public var maxParticipants: Int64?
        public var maxConcurrentParticipants: Int64?
        public var uniqueParticipants: Int64?
        public var endReason: Twilio.Insights.V1Conference.EndReason?
        public var endedBy: String?
        public var mixerRegion: Twilio.Insights.V1Conference.MixerRegion?
        public var mixerRegionRequested: Twilio.Insights.V1Conference.MixerRegionRequested?
        public var recordingEnabled: Bool?
        public var detectedIssues: JSON?
        public var tags: [Twilio.Insights.V1Conference.Tags]?
        public var tagInfo: JSON?
        public var processingState: Twilio.Insights.V1Conference.ProcessingState?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            conferenceSid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            durationSeconds: Int64? = nil,
            connectDurationSeconds: Int64? = nil,
            status: Twilio.Insights.V1Conference.Status? = nil,
            maxParticipants: Int64? = nil,
            maxConcurrentParticipants: Int64? = nil,
            uniqueParticipants: Int64? = nil,
            endReason: Twilio.Insights.V1Conference.EndReason? = nil,
            endedBy: String? = nil,
            mixerRegion: Twilio.Insights.V1Conference.MixerRegion? = nil,
            mixerRegionRequested: Twilio.Insights.V1Conference.MixerRegionRequested? = nil,
            recordingEnabled: Bool? = nil,
            detectedIssues: JSON? = nil,
            tags: [Twilio.Insights.V1Conference.Tags]? = nil,
            tagInfo: JSON? = nil,
            processingState: Twilio.Insights.V1Conference.ProcessingState? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.conferenceSid = conferenceSid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.createTime = createTime
            self.startTime = startTime
            self.endTime = endTime
            self.durationSeconds = durationSeconds
            self.connectDurationSeconds = connectDurationSeconds
            self.status = status
            self.maxParticipants = maxParticipants
            self.maxConcurrentParticipants = maxConcurrentParticipants
            self.uniqueParticipants = uniqueParticipants
            self.endReason = endReason
            self.endedBy = endedBy
            self.mixerRegion = mixerRegion
            self.mixerRegionRequested = mixerRegionRequested
            self.recordingEnabled = recordingEnabled
            self.detectedIssues = detectedIssues
            self.tags = tags
            self.tagInfo = tagInfo
            self.processingState = processingState
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Insights.V1Conference.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "not_started": .notStarted
            case "completed": .completed
            case "summary_timeout": .summaryTimeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .notStarted: "not_started"
        case .completed: "completed"
        case .summaryTimeout: "summary_timeout"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference.EndReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "last_participant_left": .lastParticipantLeft
            case "conference_ended_via_api": .conferenceEndedViaApi
            case "participant_with_end_conference_on_exit_left": .participantWithEndConferenceOnExitLeft
            case "last_participant_kicked": .lastParticipantKicked
            case "participant_with_end_conference_on_exit_kicked": .participantWithEndConferenceOnExitKicked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lastParticipantLeft: "last_participant_left"
        case .conferenceEndedViaApi: "conference_ended_via_api"
        case .participantWithEndConferenceOnExitLeft: "participant_with_end_conference_on_exit_left"
        case .lastParticipantKicked: "last_participant_kicked"
        case .participantWithEndConferenceOnExitKicked: "participant_with_end_conference_on_exit_kicked"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference.MixerRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us1": .us1
            case "us2": .us2
            case "au1": .au1
            case "br1": .br1
            case "ie1": .ie1
            case "jp1": .jp1
            case "sg1": .sg1
            case "de1": .de1
            case "in1": .in1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us1: "us1"
        case .us2: "us2"
        case .au1: "au1"
        case .br1: "br1"
        case .ie1: "ie1"
        case .jp1: "jp1"
        case .sg1: "sg1"
        case .de1: "de1"
        case .in1: "in1"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference.MixerRegionRequested {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us1": .us1
            case "us2": .us2
            case "au1": .au1
            case "br1": .br1
            case "ie1": .ie1
            case "jp1": .jp1
            case "sg1": .sg1
            case "de1": .de1
            case "in1": .in1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us1: "us1"
        case .us2: "us2"
        case .au1: "au1"
        case .br1: "br1"
        case .ie1: "ie1"
        case .jp1: "jp1"
        case .sg1: "sg1"
        case .de1: "de1"
        case .in1: "in1"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference.Tags {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invalid_requested_region": .invalidRequestedRegion
            case "duplicate_identity": .duplicateIdentity
            case "start_failure": .startFailure
            case "region_configuration_issues": .regionConfigurationIssues
            case "quality_warnings": .qualityWarnings
            case "participant_behavior_issues": .participantBehaviorIssues
            case "high_packet_loss": .highPacketLoss
            case "high_jitter": .highJitter
            case "high_latency": .highLatency
            case "low_mos": .lowMos
            case "detected_silence": .detectedSilence
            case "no_concurrent_participants": .noConcurrentParticipants
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invalidRequestedRegion: "invalid_requested_region"
        case .duplicateIdentity: "duplicate_identity"
        case .startFailure: "start_failure"
        case .regionConfigurationIssues: "region_configuration_issues"
        case .qualityWarnings: "quality_warnings"
        case .participantBehaviorIssues: "participant_behavior_issues"
        case .highPacketLoss: "high_packet_loss"
        case .highJitter: "high_jitter"
        case .highLatency: "high_latency"
        case .lowMos: "low_mos"
        case .detectedSilence: "detected_silence"
        case .noConcurrentParticipants: "no_concurrent_participants"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference.ProcessingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "in_progress": .inProgress
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .inProgress: "in_progress"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1Conference {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case notStarted
        case completed
        case summaryTimeout
        case other(String)
    }
}

extension Twilio.Insights.V1Conference {
    public enum EndReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lastParticipantLeft
        case conferenceEndedViaApi
        case participantWithEndConferenceOnExitLeft
        case lastParticipantKicked
        case participantWithEndConferenceOnExitKicked
        case other(String)
    }
}

extension Twilio.Insights.V1Conference {
    public enum MixerRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case us2
        case au1
        case br1
        case ie1
        case jp1
        case sg1
        case de1
        case in1
        case other(String)
    }
}

extension Twilio.Insights.V1Conference {
    public enum MixerRegionRequested: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case us2
        case au1
        case br1
        case ie1
        case jp1
        case sg1
        case de1
        case in1
        case other(String)
    }
}

extension Twilio.Insights.V1Conference {
    public enum Tags: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invalidRequestedRegion
        case duplicateIdentity
        case startFailure
        case regionConfigurationIssues
        case qualityWarnings
        case participantBehaviorIssues
        case highPacketLoss
        case highJitter
        case highLatency
        case lowMos
        case detectedSilence
        case noConcurrentParticipants
        case other(String)
    }
}

extension Twilio.Insights.V1Conference {
    public enum ProcessingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case inProgress
        case timeout
        case other(String)
    }
}
