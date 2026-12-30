public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingPortInPhoneNumberResult: Hashable, Sendable, JSON.Coded {
        public var notPortabilityReason: String?
        public var notPortabilityReasonCode: Int64?
        public var numberType: String?
        public var phoneNumber: String?
        public var portDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var portInPhoneNumberSid: String?
        public var portInPhoneNumberStatus: String?
        public var portable: Bool?
        public var rejectionReason: String?
        public var rejectionReasonCode: String?
        public var statusLastTimeUpdatedTimestamp: String?
        public var externalPortingVendorPhoneNumberId: String?

        public init(
            notPortabilityReason: String? = nil,
            notPortabilityReasonCode: Int64? = nil,
            numberType: String? = nil,
            phoneNumber: String? = nil,
            portDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            portInPhoneNumberSid: String? = nil,
            portInPhoneNumberStatus: String? = nil,
            portable: Bool? = nil,
            rejectionReason: String? = nil,
            rejectionReasonCode: String? = nil,
            statusLastTimeUpdatedTimestamp: String? = nil,
            externalPortingVendorPhoneNumberId: String? = nil
        ) {
            self.notPortabilityReason = notPortabilityReason
            self.notPortabilityReasonCode = notPortabilityReasonCode
            self.numberType = numberType
            self.phoneNumber = phoneNumber
            self.portDate = portDate
            self.portInPhoneNumberSid = portInPhoneNumberSid
            self.portInPhoneNumberStatus = portInPhoneNumberStatus
            self.portable = portable
            self.rejectionReason = rejectionReason
            self.rejectionReasonCode = rejectionReasonCode
            self.statusLastTimeUpdatedTimestamp = statusLastTimeUpdatedTimestamp
            self.externalPortingVendorPhoneNumberId = externalPortingVendorPhoneNumberId
        }
    }
}
