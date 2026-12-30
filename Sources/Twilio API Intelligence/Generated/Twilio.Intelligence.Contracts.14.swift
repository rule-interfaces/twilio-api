public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.List
            func create(
                _ request: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Create
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Create
            func get(id: String) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Get
            func update(
                id: String,
                _ request: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Update
            ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.Update
            func delete(id: String) async throws(Twilio.Intelligence.Failure)
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Configurations"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.ListQuery.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/ControlPlane/Configurations"
        HTTP.Body.json(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Create.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/ControlPlane/Configurations"
        \.id
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v3/ControlPlane/Configurations"
        \.id
        HTTP.Body.json(TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request.Update.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/ControlPlane/Configurations"
        \.id
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var rules: [Twilio.Intelligence.RuleCreationRequestPayload]
        public var description: String?

        public init(displayName: String, rules: [Twilio.Intelligence.RuleCreationRequestPayload], description: String? = nil) {
            self.displayName = displayName
            self.rules = rules
            self.description = description
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var rules: [Twilio.Intelligence.RuleUpdateRequestPayload]
        public var description: String?

        public init(displayName: String, rules: [Twilio.Intelligence.RuleUpdateRequestPayload], description: String? = nil) {
            self.displayName = displayName
            self.rules = rules
            self.description = description
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Intelligence.IntelligenceConfiguration]
        public var meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.List.Meta

        public init(items: [Twilio.Intelligence.IntelligenceConfiguration], meta: TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.List.Meta) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var version: Int64
        public var rules: [Twilio.Intelligence.Rule]
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            accountId: String,
            id: String,
            displayName: String,
            version: Int64,
            rules: [Twilio.Intelligence.Rule],
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.accountId = accountId
            self.id = id
            self.displayName = displayName
            self.version = version
            self.rules = rules
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var version: Int64
        public var rules: [Twilio.Intelligence.Rule]
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            accountId: String,
            id: String,
            displayName: String,
            version: Int64,
            rules: [Twilio.Intelligence.Rule],
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.accountId = accountId
            self.id = id
            self.displayName = displayName
            self.version = version
            self.rules = rules
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String
        public var id: String
        @Named("displayName")
        public var displayName: String
        public var version: Int64
        public var rules: [Twilio.Intelligence.Rule]
        @Named("dateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("dateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            accountId: String,
            id: String,
            displayName: String,
            version: Int64,
            rules: [Twilio.Intelligence.Rule],
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.accountId = accountId
            self.id = id
            self.displayName = displayName
            self.version = version
            self.rules = rules
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.description = description
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.ControlPlane.Configurations.Reply.List {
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
