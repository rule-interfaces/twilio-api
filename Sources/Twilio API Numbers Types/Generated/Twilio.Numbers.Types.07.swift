public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingPortIn: Hashable, Sendable, JSON.Coded {
        public var portInRequestSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var accountSid: String?
        public var notificationEmails: [String]?
        public var targetPortInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var targetPortInTimeRangeStart: String?
        public var targetPortInTimeRangeEnd: String?
        public var portInRequestStatus: String?
        public var orderCancellationReason: String?
        public var losingCarrierInformation: Twilio.Numbers.V1PortingLosingCarrierInformation?
        public var phoneNumbers: [Twilio.Numbers.V1PortingPortInPhoneNumberResult]?
        public var bundleSid: String?
        public var portabilityAdvanceCarrier: String?
        public var autoCancelApprovalNumbers: String?
        public var documents: [String]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var supportTicketId: Int64?
        public var signatureRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            portInRequestSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            accountSid: String? = nil,
            notificationEmails: [String]? = nil,
            targetPortInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            targetPortInTimeRangeStart: String? = nil,
            targetPortInTimeRangeEnd: String? = nil,
            portInRequestStatus: String? = nil,
            orderCancellationReason: String? = nil,
            losingCarrierInformation: Twilio.Numbers.V1PortingLosingCarrierInformation? = nil,
            phoneNumbers: [Twilio.Numbers.V1PortingPortInPhoneNumberResult]? = nil,
            bundleSid: String? = nil,
            portabilityAdvanceCarrier: String? = nil,
            autoCancelApprovalNumbers: String? = nil,
            documents: [String]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            supportTicketId: Int64? = nil,
            signatureRequestUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.portInRequestSid = portInRequestSid
            self.url = url
            self.accountSid = accountSid
            self.notificationEmails = notificationEmails
            self.targetPortInDate = targetPortInDate
            self.targetPortInTimeRangeStart = targetPortInTimeRangeStart
            self.targetPortInTimeRangeEnd = targetPortInTimeRangeEnd
            self.portInRequestStatus = portInRequestStatus
            self.orderCancellationReason = orderCancellationReason
            self.losingCarrierInformation = losingCarrierInformation
            self.phoneNumbers = phoneNumbers
            self.bundleSid = bundleSid
            self.portabilityAdvanceCarrier = portabilityAdvanceCarrier
            self.autoCancelApprovalNumbers = autoCancelApprovalNumbers
            self.documents = documents
            self.dateCreated = dateCreated
            self.supportTicketId = supportTicketId
            self.signatureRequestUrl = signatureRequestUrl
        }
    }
}
