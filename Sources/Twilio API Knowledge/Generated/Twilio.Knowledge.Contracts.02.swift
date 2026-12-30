public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Knowledge_Types

extension TwilioKnowledgeContracts.API.V1.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chunks: Chunks.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Request.ListQuery
            ) async throws(Twilio.Knowledge.Failure) -> TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply.List
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks: HTTP.Interface {}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Knowledge"
        \.id
        "Chunks"
        HTTP.Query.form(TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Request.ListQuery.self)
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks {
    public enum Request {}
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Request {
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

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks {
    public enum Reply {}
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var chunks: [Twilio.Knowledge.ServiceKnowledgeChunk]?
        public var meta: TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply.List.Meta?

        public init(chunks: [Twilio.Knowledge.ServiceKnowledgeChunk]? = nil, meta: TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply.List.Meta? = nil) {
            self.chunks = chunks
            self.meta = meta
        }
    }
}

extension TwilioKnowledgeContracts.API.V1.Knowledge.Chunks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}
