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
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var stop: TwilioLookupsContracts.API.V2.Jobs.Stop { get }
            func list(_ query: TwilioLookupsContracts.API.V2.Jobs.Request.ListQuery) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.Jobs.Reply.List
            func create(_ request: TwilioLookupsContracts.API.V2.Jobs.Request.Create) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse
            func get(jobSid: String) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse
        }
    }
}

extension TwilioLookupsContracts.API.V2.Jobs: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Jobs"
        HTTP.Query.form(TwilioLookupsContracts.API.V2.Jobs.Request.ListQuery.self)
    }
}

extension TwilioLookupsContracts.API.V2.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Jobs"
        HTTP.Body.json(TwilioLookupsContracts.API.V2.Jobs.Request.Create.self)
    }
}

extension TwilioLookupsContracts.API.V2.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Jobs"
        \.jobSid
    }
}

extension TwilioLookupsContracts.API.V2.Jobs {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioLookupsContracts.API.V2.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var description: String?
        public var thresholds: Twilio.Lookups.JobThresholds?

        public init(friendlyName: String? = nil, description: String? = nil, thresholds: Twilio.Lookups.JobThresholds? = nil) {
            self.friendlyName = friendlyName
            self.description = description
            self.thresholds = thresholds
        }
    }
}

extension TwilioLookupsContracts.API.V2.Jobs {
    public enum Reply {}
}

extension TwilioLookupsContracts.API.V2.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var metadata: TwilioLookupsContracts.API.V2.Jobs.Reply.List.Metadata?
        public var jobs: [Twilio.Lookups.LookupJobResponse]?

        public init(metadata: TwilioLookupsContracts.API.V2.Jobs.Reply.List.Metadata? = nil, jobs: [Twilio.Lookups.LookupJobResponse]? = nil) {
            self.metadata = metadata
            self.jobs = jobs
        }
    }
}

extension TwilioLookupsContracts.API.V2.Jobs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var nextPageToken: String?
        public var previousPageToken: String?
        public var pageSize: Int64?

        public init(nextPageToken: String? = nil, previousPageToken: String? = nil, pageSize: Int64? = nil) {
            self.nextPageToken = nextPageToken
            self.previousPageToken = previousPageToken
            self.pageSize = pageSize
        }
    }
}
