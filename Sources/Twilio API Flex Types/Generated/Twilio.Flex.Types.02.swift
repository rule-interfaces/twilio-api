public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Configuration: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var attributes: JSON?
        public var status: Twilio.Flex.V1Configuration.Status?
        public var taskrouterWorkspaceSid: String?
        public var taskrouterTargetWorkflowSid: String?
        public var taskrouterTargetTaskqueueSid: String?
        public var taskrouterTaskqueues: [JSON]?
        public var taskrouterSkills: [JSON]?
        public var taskrouterWorkerChannels: JSON?
        public var taskrouterWorkerAttributes: JSON?
        public var taskrouterOfflineActivitySid: String?
        public var runtimeDomain: String?
        public var messagingServiceInstanceSid: String?
        public var chatServiceInstanceSid: String?
        public var flexServiceInstanceSid: String?
        public var flexInstanceSid: String?
        public var uiLanguage: String?
        public var uiAttributes: JSON?
        public var uiDependencies: JSON?
        public var uiVersion: String?
        public var serviceVersion: String?
        public var callRecordingEnabled: Bool?
        public var callRecordingWebhookUrl: String?
        public var crmEnabled: Bool?
        public var crmType: String?
        public var crmCallbackUrl: String?
        public var crmFallbackUrl: String?
        public var crmAttributes: JSON?
        public var publicAttributes: JSON?
        public var pluginServiceEnabled: Bool?
        public var pluginServiceAttributes: JSON?
        public var integrations: [JSON]?
        public var outboundCallFlows: JSON?
        public var serverlessServiceSids: [String]?
        public var queueStatsConfiguration: JSON?
        public var notifications: JSON?
        public var markdown: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var flexInsightsHr: JSON?
        public var flexInsightsDrilldown: Bool?
        public var flexUrl: String?
        public var channelConfigs: [JSON]?
        public var debuggerIntegration: JSON?
        public var flexUiStatusReport: JSON?
        public var agentConvEndMethods: JSON?
        public var citrixVoiceVdi: JSON?
        public var offlineConfig: JSON?

        @inline(never)
        public init(
            accountSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: JSON? = nil,
            status: Twilio.Flex.V1Configuration.Status? = nil,
            taskrouterWorkspaceSid: String? = nil,
            taskrouterTargetWorkflowSid: String? = nil,
            taskrouterTargetTaskqueueSid: String? = nil,
            taskrouterTaskqueues: [JSON]? = nil,
            taskrouterSkills: [JSON]? = nil,
            taskrouterWorkerChannels: JSON? = nil,
            taskrouterWorkerAttributes: JSON? = nil,
            taskrouterOfflineActivitySid: String? = nil,
            runtimeDomain: String? = nil,
            messagingServiceInstanceSid: String? = nil,
            chatServiceInstanceSid: String? = nil,
            flexServiceInstanceSid: String? = nil,
            flexInstanceSid: String? = nil,
            uiLanguage: String? = nil,
            uiAttributes: JSON? = nil,
            uiDependencies: JSON? = nil,
            uiVersion: String? = nil,
            serviceVersion: String? = nil,
            callRecordingEnabled: Bool? = nil,
            callRecordingWebhookUrl: String? = nil,
            crmEnabled: Bool? = nil,
            crmType: String? = nil,
            crmCallbackUrl: String? = nil,
            crmFallbackUrl: String? = nil,
            crmAttributes: JSON? = nil,
            publicAttributes: JSON? = nil,
            pluginServiceEnabled: Bool? = nil,
            pluginServiceAttributes: JSON? = nil,
            integrations: [JSON]? = nil,
            outboundCallFlows: JSON? = nil,
            serverlessServiceSids: [String]? = nil,
            queueStatsConfiguration: JSON? = nil,
            notifications: JSON? = nil,
            markdown: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            flexInsightsHr: JSON? = nil,
            flexInsightsDrilldown: Bool? = nil,
            flexUrl: String? = nil,
            channelConfigs: [JSON]? = nil,
            debuggerIntegration: JSON? = nil,
            flexUiStatusReport: JSON? = nil,
            agentConvEndMethods: JSON? = nil,
            citrixVoiceVdi: JSON? = nil,
            offlineConfig: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
            self.status = status
            self.taskrouterWorkspaceSid = taskrouterWorkspaceSid
            self.taskrouterTargetWorkflowSid = taskrouterTargetWorkflowSid
            self.taskrouterTargetTaskqueueSid = taskrouterTargetTaskqueueSid
            self.taskrouterTaskqueues = taskrouterTaskqueues
            self.taskrouterSkills = taskrouterSkills
            self.taskrouterWorkerChannels = taskrouterWorkerChannels
            self.taskrouterWorkerAttributes = taskrouterWorkerAttributes
            self.taskrouterOfflineActivitySid = taskrouterOfflineActivitySid
            self.runtimeDomain = runtimeDomain
            self.messagingServiceInstanceSid = messagingServiceInstanceSid
            self.chatServiceInstanceSid = chatServiceInstanceSid
            self.flexServiceInstanceSid = flexServiceInstanceSid
            self.flexInstanceSid = flexInstanceSid
            self.uiLanguage = uiLanguage
            self.uiAttributes = uiAttributes
            self.uiDependencies = uiDependencies
            self.uiVersion = uiVersion
            self.serviceVersion = serviceVersion
            self.callRecordingEnabled = callRecordingEnabled
            self.callRecordingWebhookUrl = callRecordingWebhookUrl
            self.crmEnabled = crmEnabled
            self.crmType = crmType
            self.crmCallbackUrl = crmCallbackUrl
            self.crmFallbackUrl = crmFallbackUrl
            self.crmAttributes = crmAttributes
            self.publicAttributes = publicAttributes
            self.pluginServiceEnabled = pluginServiceEnabled
            self.pluginServiceAttributes = pluginServiceAttributes
            self.integrations = integrations
            self.outboundCallFlows = outboundCallFlows
            self.serverlessServiceSids = serverlessServiceSids
            self.queueStatsConfiguration = queueStatsConfiguration
            self.notifications = notifications
            self.markdown = markdown
            self.url = url
            self.flexInsightsHr = flexInsightsHr
            self.flexInsightsDrilldown = flexInsightsDrilldown
            self.flexUrl = flexUrl
            self.channelConfigs = channelConfigs
            self.debuggerIntegration = debuggerIntegration
            self.flexUiStatusReport = flexUiStatusReport
            self.agentConvEndMethods = agentConvEndMethods
            self.citrixVoiceVdi = citrixVoiceVdi
            self.offlineConfig = offlineConfig
        }
    }
}

extension Twilio.Flex.V1Configuration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "inprogress": .inprogress
            case "notstarted": .notstarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .inprogress: "inprogress"
        case .notstarted: "notstarted"
        case .other(let value): value
        }
    }
}

extension Twilio.Flex.V1Configuration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case inprogress
        case notstarted
        case other(String)
    }
}
