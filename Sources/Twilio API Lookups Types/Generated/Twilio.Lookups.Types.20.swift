public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobResult: Hashable, Sendable, JSON.Coded {
        public var fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var totalCount: Int32?
        public var processedCount: Int32?
        public var successCount: Int32?
        public var errorCount: Int32?
        public var details: String?
        public var errorFileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            totalCount: Int32? = nil,
            processedCount: Int32? = nil,
            successCount: Int32? = nil,
            errorCount: Int32? = nil,
            details: String? = nil,
            errorFileUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fileUrl = fileUrl
            self.totalCount = totalCount
            self.processedCount = processedCount
            self.successCount = successCount
            self.errorCount = errorCount
            self.details = details
            self.errorFileUrl = errorFileUrl
            self.expiresAt = expiresAt
        }
    }
}
