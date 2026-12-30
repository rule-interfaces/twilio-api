public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileImportCreatedResponse: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String
        public var url: String
        @Named("operationId")
        public var operationId: String?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("statusUrl")
        public var statusUrl: String?

        public init(importId: String, url: String, operationId: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, statusUrl: String? = nil) {
            self.importId = importId
            self.url = url
            self.operationId = operationId
            self.createdAt = createdAt
            self.statusUrl = statusUrl
        }
    }
}
