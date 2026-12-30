import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OperatorResults: OperatorResults.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioIntelligenceContracts.API.V3.OperatorResults.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.OperatorResults.Reply.List
            func get(operatorResultId: String) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.OperatorResultsResponseV1
            func delete(operatorResultId: String) async throws(Twilio.Intelligence.Failure)
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/OperatorResults"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V3.OperatorResults.Request.ListQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/OperatorResults"
        \.operatorResultId
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/OperatorResults"
        \.operatorResultId
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("conversationId")
        public var conversationId: String?
        @Named("intelligenceConfigurationId")
        public var intelligenceConfigurationId: String?
        @Named("operatorId")
        public var operatorId: String?
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(conversationId: String? = nil, intelligenceConfigurationId: String? = nil, operatorId: String? = nil, pageSize: Int64? = nil, pageToken: String? = nil) {
            self.conversationId = conversationId
            self.intelligenceConfigurationId = intelligenceConfigurationId
            self.operatorId = operatorId
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Intelligence.OperatorResultsResponseV1]
        public var meta: TwilioIntelligenceContracts.API.V3.OperatorResults.Reply.List.Meta

        public init(items: [Twilio.Intelligence.OperatorResultsResponseV1], meta: TwilioIntelligenceContracts.API.V3.OperatorResults.Reply.List.Meta) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.OperatorResults.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("pageSize")
        public var pageSize: Int64
        @Named("previousToken")
        public var previousToken: String?
        @Named("nextToken")
        public var nextToken: String?

        public init(key: String, pageSize: Int64, previousToken: String? = nil, nextToken: String? = nil) {
            self.key = key
            self.pageSize = pageSize
            self.previousToken = previousToken
            self.nextToken = nextToken
        }
    }
}
