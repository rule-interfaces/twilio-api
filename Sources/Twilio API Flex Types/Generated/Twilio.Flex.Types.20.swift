public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsSegments: Hashable, Sendable, JSON.Coded {
        public var segmentId: String?
        public var externalId: String?
        public var queue: String?
        public var externalContact: String?
        public var externalSegmentLinkId: String?
        public var date: String?
        public var accountId: String?
        public var externalSegmentLink: String?
        public var agentId: String?
        public var agentPhone: String?
        public var agentName: String?
        public var agentTeamName: String?
        public var agentTeamNameInHierarchy: String?
        public var agentLink: String?
        public var customerPhone: String?
        public var customerName: String?
        public var customerLink: String?
        public var segmentRecordingOffset: String?
        public var media: JSON?
        public var assessmentType: JSON?
        public var assessmentPercentage: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            segmentId: String? = nil,
            externalId: String? = nil,
            queue: String? = nil,
            externalContact: String? = nil,
            externalSegmentLinkId: String? = nil,
            date: String? = nil,
            accountId: String? = nil,
            externalSegmentLink: String? = nil,
            agentId: String? = nil,
            agentPhone: String? = nil,
            agentName: String? = nil,
            agentTeamName: String? = nil,
            agentTeamNameInHierarchy: String? = nil,
            agentLink: String? = nil,
            customerPhone: String? = nil,
            customerName: String? = nil,
            customerLink: String? = nil,
            segmentRecordingOffset: String? = nil,
            media: JSON? = nil,
            assessmentType: JSON? = nil,
            assessmentPercentage: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.segmentId = segmentId
            self.externalId = externalId
            self.queue = queue
            self.externalContact = externalContact
            self.externalSegmentLinkId = externalSegmentLinkId
            self.date = date
            self.accountId = accountId
            self.externalSegmentLink = externalSegmentLink
            self.agentId = agentId
            self.agentPhone = agentPhone
            self.agentName = agentName
            self.agentTeamName = agentTeamName
            self.agentTeamNameInHierarchy = agentTeamNameInHierarchy
            self.agentLink = agentLink
            self.customerPhone = customerPhone
            self.customerName = customerName
            self.customerLink = customerLink
            self.segmentRecordingOffset = segmentRecordingOffset
            self.media = media
            self.assessmentType = assessmentType
            self.assessmentPercentage = assessmentPercentage
            self.url = url
        }
    }
}
