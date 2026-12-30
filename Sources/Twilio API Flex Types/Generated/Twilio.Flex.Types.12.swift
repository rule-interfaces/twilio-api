public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsAssessmentsComment: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var assessmentSid: String?
        public var comment: JSON?
        public var offset: String?
        public var report: Bool?
        public var weight: String?
        public var agentId: String?
        public var segmentId: String?
        public var userName: String?
        public var userEmail: String?
        public var timestamp: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            assessmentSid: String? = nil,
            comment: JSON? = nil,
            offset: String? = nil,
            report: Bool? = nil,
            weight: String? = nil,
            agentId: String? = nil,
            segmentId: String? = nil,
            userName: String? = nil,
            userEmail: String? = nil,
            timestamp: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.assessmentSid = assessmentSid
            self.comment = comment
            self.offset = offset
            self.report = report
            self.weight = weight
            self.agentId = agentId
            self.segmentId = segmentId
            self.userName = userName
            self.userEmail = userEmail
            self.timestamp = timestamp
            self.url = url
        }
    }
}
