public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingPortInPhoneNumber: Hashable, Sendable, JSON.Coded {
        public var portInRequestSid: String?
        public var phoneNumberSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var accountSid: String?
        public var phoneNumberType: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var country: String?
        public var missingRequiredFields: Bool?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var phoneNumber: String?
        public var portable: Bool?
        public var notPortabilityReason: String?
        public var notPortabilityReasonCode: Int64?
        public var portInPhoneNumberStatus: String?
        public var portOutPin: Int64?
        public var rejectionReason: String?
        public var rejectionReasonCode: Int64?
        public var portDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            portInRequestSid: String? = nil,
            phoneNumberSid: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            accountSid: String? = nil,
            phoneNumberType: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            country: String? = nil,
            missingRequiredFields: Bool? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            phoneNumber: String? = nil,
            portable: Bool? = nil,
            notPortabilityReason: String? = nil,
            notPortabilityReasonCode: Int64? = nil,
            portInPhoneNumberStatus: String? = nil,
            portOutPin: Int64? = nil,
            rejectionReason: String? = nil,
            rejectionReasonCode: Int64? = nil,
            portDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.portInRequestSid = portInRequestSid
            self.phoneNumberSid = phoneNumberSid
            self.url = url
            self.accountSid = accountSid
            self.phoneNumberType = phoneNumberType
            self.dateCreated = dateCreated
            self.country = country
            self.missingRequiredFields = missingRequiredFields
            self.lastUpdated = lastUpdated
            self.phoneNumber = phoneNumber
            self.portable = portable
            self.notPortabilityReason = notPortabilityReason
            self.notPortabilityReasonCode = notPortabilityReasonCode
            self.portInPhoneNumberStatus = portInPhoneNumberStatus
            self.portOutPin = portOutPin
            self.rejectionReason = rejectionReason
            self.rejectionReasonCode = rejectionReasonCode
            self.portDate = portDate
        }
    }
}
