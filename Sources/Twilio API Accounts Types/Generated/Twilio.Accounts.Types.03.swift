public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Accounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceSignalsCheck: Hashable, Sendable, JSON.Coded {
        public var signals: Twilio.Accounts.ComplianceSignalsCheck.Signals?

        public init(signals: Twilio.Accounts.ComplianceSignalsCheck.Signals? = nil) {
            self.signals = signals
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OUTSIDE_QUIET_HOURS": .outsideQuietHours
            case "EXEMPT_USE_CASE": .exemptUseCase
            case "STATE_QUIET_HOURS": .stateQuietHours
            case "FEDERAL_QUIET_HOURS": .federalQuietHours
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .outsideQuietHours: "OUTSIDE_QUIET_HOURS"
        case .exemptUseCase: "EXEMPT_USE_CASE"
        case .stateQuietHours: "STATE_QUIET_HOURS"
        case .federalQuietHours: "FEDERAL_QUIET_HOURS"
        case .other(let value): value
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.EvaluatedUseCase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ESSENTIAL": .essential
            case "NON_ESSENTIAL": .nonEssential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .essential: "ESSENTIAL"
        case .nonEssential: "NON_ESSENTIAL"
        case .other(let value): value
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case outsideQuietHours
        case exemptUseCase
        case stateQuietHours
        case federalQuietHours
        case other(String)
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours {
    public enum EvaluatedUseCase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case essential
        case nonEssential
        case other(String)
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        @Named("countryIsoCode")
        public var countryIsoCode: String?
        @Named("stateCode")
        public var stateCode: String?

        public init(countryIsoCode: String? = nil, stateCode: String? = nil) {
            self.countryIsoCode = countryIsoCode
            self.stateCode = stateCode
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendingWindow: Hashable, Sendable, JSON.Coded {
        @Named("startAt")
        public var startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endAt")
        public var endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(startAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.startAt = startAt
            self.endAt = endAt
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck.Signals {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuietHours: Hashable, Sendable, JSON.Coded {
        @Named("isActive")
        public var isActive: Bool?
        public var reason: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.Reason?
        @Named("evaluatedUseCase")
        public var evaluatedUseCase: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.EvaluatedUseCase?
        public var location: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.Location?
        @Named("sendingWindow")
        public var sendingWindow: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.SendingWindow?

        public init(
            isActive: Bool? = nil,
            reason: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.Reason? = nil,
            evaluatedUseCase: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.EvaluatedUseCase? = nil,
            location: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.Location? = nil,
            sendingWindow: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours.SendingWindow? = nil
        ) {
            self.isActive = isActive
            self.reason = reason
            self.evaluatedUseCase = evaluatedUseCase
            self.location = location
            self.sendingWindow = sendingWindow
        }
    }
}

extension Twilio.Accounts.ComplianceSignalsCheck {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Signals: Hashable, Sendable, JSON.Coded {
        @Named("quietHours")
        public var quietHours: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours?

        public init(quietHours: Twilio.Accounts.ComplianceSignalsCheck.Signals.QuietHours? = nil) {
            self.quietHours = quietHours
        }
    }
}
