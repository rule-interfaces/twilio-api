import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountReport: Hashable, Sendable, JSON.Coded {
        public var callDeliverabilityScore: Double?
        public var callAnswerScore: Double?
        public var totalCalls: Int64?
        public var callDirection: Twilio.Insights.AccountReport.CallDirection?
        public var callState: Twilio.Insights.AccountReport.CallState?
        public var callType: Twilio.Insights.AccountReport.CallType?
        public var aloc: Double?
        public var twilioEdgeLocation: [String: Int64]?
        public var callerCountryCode: [String: Int64]?
        public var calleeCountryCode: [String: Int64]?
        public var averageQueueTimeMs: Double?
        public var silentCallsPercentage: Double?
        public var networkIssues: Twilio.Insights.AccountReport.NetworkIssues?
        @Named("KYT")
        public var kyt: Twilio.Insights.AccountReport.KYT?
        public var answeringMachineDetection: Twilio.Insights.AccountReport.AnsweringMachineDetection?

        public init(
            callDeliverabilityScore: Double? = nil,
            callAnswerScore: Double? = nil,
            totalCalls: Int64? = nil,
            callDirection: Twilio.Insights.AccountReport.CallDirection? = nil,
            callState: Twilio.Insights.AccountReport.CallState? = nil,
            callType: Twilio.Insights.AccountReport.CallType? = nil,
            aloc: Double? = nil,
            twilioEdgeLocation: [String: Int64]? = nil,
            callerCountryCode: [String: Int64]? = nil,
            calleeCountryCode: [String: Int64]? = nil,
            averageQueueTimeMs: Double? = nil,
            silentCallsPercentage: Double? = nil,
            networkIssues: Twilio.Insights.AccountReport.NetworkIssues? = nil,
            kyt: Twilio.Insights.AccountReport.KYT? = nil,
            answeringMachineDetection: Twilio.Insights.AccountReport.AnsweringMachineDetection? = nil
        ) {
            self.callDeliverabilityScore = callDeliverabilityScore
            self.callAnswerScore = callAnswerScore
            self.totalCalls = totalCalls
            self.callDirection = callDirection
            self.callState = callState
            self.callType = callType
            self.aloc = aloc
            self.twilioEdgeLocation = twilioEdgeLocation
            self.callerCountryCode = callerCountryCode
            self.calleeCountryCode = calleeCountryCode
            self.averageQueueTimeMs = averageQueueTimeMs
            self.silentCallsPercentage = silentCallsPercentage
            self.networkIssues = networkIssues
            self.kyt = kyt
            self.answeringMachineDetection = answeringMachineDetection
        }
    }
}

extension Twilio.Insights.AccountReport.NetworkIssues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sdk: Hashable, Sendable, JSON.Coded {
        public var iceFailuresPercentage: Double?
        public var highLatencyPercentage: Double?
        public var highPacketLossPercentage: Double?
        public var highJitterPercentage: Double?

        public init(iceFailuresPercentage: Double? = nil, highLatencyPercentage: Double? = nil, highPacketLossPercentage: Double? = nil, highJitterPercentage: Double? = nil) {
            self.iceFailuresPercentage = iceFailuresPercentage
            self.highLatencyPercentage = highLatencyPercentage
            self.highPacketLossPercentage = highPacketLossPercentage
            self.highJitterPercentage = highJitterPercentage
        }
    }
}

extension Twilio.Insights.AccountReport.NetworkIssues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioGateway: Hashable, Sendable, JSON.Coded {
        public var highLatencyPercentage: Double?
        public var highPacketLossPercentage: Double?
        public var highJitterPercentage: Double?

        public init(highLatencyPercentage: Double? = nil, highPacketLossPercentage: Double? = nil, highJitterPercentage: Double? = nil) {
            self.highLatencyPercentage = highLatencyPercentage
            self.highPacketLossPercentage = highPacketLossPercentage
            self.highJitterPercentage = highJitterPercentage
        }
    }
}

extension Twilio.Insights.AccountReport.KYT {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutboundCarrierCalling: Hashable, Sendable, JSON.Coded {
        public var uniqueCallingNumbers: Int64?
        public var uniqueCalledNumbers: Int64?
        public var blockedCallsByCarrier: [Twilio.Insights.CountyCarrierValue]?
        public var shortDurationCallsPercentage: Double?
        public var longDurationCallsPercentage: Double?
        public var potentialRobocallsPercentage: Double?
        public var brandedCalling: Twilio.Insights.BrandedCalling?
        public var voiceIntegrity: Twilio.Insights.VoiceIntegrity?
        public var stirShaken: Twilio.Insights.StirShaken?

        public init(
            uniqueCallingNumbers: Int64? = nil,
            uniqueCalledNumbers: Int64? = nil,
            blockedCallsByCarrier: [Twilio.Insights.CountyCarrierValue]? = nil,
            shortDurationCallsPercentage: Double? = nil,
            longDurationCallsPercentage: Double? = nil,
            potentialRobocallsPercentage: Double? = nil,
            brandedCalling: Twilio.Insights.BrandedCalling? = nil,
            voiceIntegrity: Twilio.Insights.VoiceIntegrity? = nil,
            stirShaken: Twilio.Insights.StirShaken? = nil
        ) {
            self.uniqueCallingNumbers = uniqueCallingNumbers
            self.uniqueCalledNumbers = uniqueCalledNumbers
            self.blockedCallsByCarrier = blockedCallsByCarrier
            self.shortDurationCallsPercentage = shortDurationCallsPercentage
            self.longDurationCallsPercentage = longDurationCallsPercentage
            self.potentialRobocallsPercentage = potentialRobocallsPercentage
            self.brandedCalling = brandedCalling
            self.voiceIntegrity = voiceIntegrity
            self.stirShaken = stirShaken
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallDirection: Hashable, Sendable, JSON.Coded {
        public var outbound: Int64?
        public var inbound: Int64?

        public init(outbound: Int64? = nil, inbound: Int64? = nil) {
            self.outbound = outbound
            self.inbound = inbound
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallState: Hashable, Sendable, JSON.Coded {
        public var completed: Int64?
        public var fail: Int64?
        public var busy: Int64?
        public var noanswer: Int64?
        public var canceled: Int64?

        public init(completed: Int64? = nil, fail: Int64? = nil, busy: Int64? = nil, noanswer: Int64? = nil, canceled: Int64? = nil) {
            self.completed = completed
            self.fail = fail
            self.busy = busy
            self.noanswer = noanswer
            self.canceled = canceled
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallType: Hashable, Sendable, JSON.Coded {
        public var carrier: Int64?
        public var sip: Int64?
        public var trunking: Int64?
        public var client: Int64?
        public var whatsapp: Int64?

        public init(carrier: Int64? = nil, sip: Int64? = nil, trunking: Int64? = nil, client: Int64? = nil, whatsapp: Int64? = nil) {
            self.carrier = carrier
            self.sip = sip
            self.trunking = trunking
            self.client = client
            self.whatsapp = whatsapp
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkIssues: Hashable, Sendable, JSON.Coded {
        public var sdk: Twilio.Insights.AccountReport.NetworkIssues.Sdk?
        public var twilioGateway: Twilio.Insights.AccountReport.NetworkIssues.TwilioGateway?

        public init(sdk: Twilio.Insights.AccountReport.NetworkIssues.Sdk? = nil, twilioGateway: Twilio.Insights.AccountReport.NetworkIssues.TwilioGateway? = nil) {
            self.sdk = sdk
            self.twilioGateway = twilioGateway
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYT: Hashable, Sendable, JSON.Coded {
        public var outboundCarrierCalling: Twilio.Insights.AccountReport.KYT.OutboundCarrierCalling?

        public init(outboundCarrierCalling: Twilio.Insights.AccountReport.KYT.OutboundCarrierCalling? = nil) {
            self.outboundCarrierCalling = outboundCarrierCalling
        }
    }
}

extension Twilio.Insights.AccountReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnsweringMachineDetection: Hashable, Sendable, JSON.Coded {
        public var totalCalls: Int64?
        public var answeredByHumanPercentage: Double?
        public var answeredByMachinePercentage: Double?

        public init(totalCalls: Int64? = nil, answeredByHumanPercentage: Double? = nil, answeredByMachinePercentage: Double? = nil) {
            self.totalCalls = totalCalls
            self.answeredByHumanPercentage = answeredByHumanPercentage
            self.answeredByMachinePercentage = answeredByMachinePercentage
        }
    }
}
