public import JSON
public import JSON_Macros

extension Twilio.Trunking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrunkRecording: Hashable, Sendable, JSON.Coded {
        public var mode: Twilio.Trunking.TrunkRecording.Mode?
        public var trim: Twilio.Trunking.TrunkRecording.Trim?

        public init(mode: Twilio.Trunking.TrunkRecording.Mode? = nil, trim: Twilio.Trunking.TrunkRecording.Trim? = nil) {
            self.mode = mode
            self.trim = trim
        }
    }
}

extension Twilio.Trunking.TrunkRecording.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "do-not-record": .doNotRecord
            case "record-from-ringing": .recordFromRinging
            case "record-from-answer": .recordFromAnswer
            case "record-from-ringing-dual": .recordFromRingingDual
            case "record-from-answer-dual": .recordFromAnswerDual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doNotRecord: "do-not-record"
        case .recordFromRinging: "record-from-ringing"
        case .recordFromAnswer: "record-from-answer"
        case .recordFromRingingDual: "record-from-ringing-dual"
        case .recordFromAnswerDual: "record-from-answer-dual"
        case .other(let value): value
        }
    }
}

extension Twilio.Trunking.TrunkRecording.Trim {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trim-silence": .trimSilence
            case "do-not-trim": .doNotTrim
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trimSilence: "trim-silence"
        case .doNotTrim: "do-not-trim"
        case .other(let value): value
        }
    }
}

extension Twilio.Trunking.TrunkRecording {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doNotRecord
        case recordFromRinging
        case recordFromAnswer
        case recordFromRingingDual
        case recordFromAnswerDual
        case other(String)
    }
}

extension Twilio.Trunking.TrunkRecording {
    public enum Trim: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trimSilence
        case doNotTrim
        case other(String)
    }
}
