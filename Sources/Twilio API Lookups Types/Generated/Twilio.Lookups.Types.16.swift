public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsPumpingRiskInfo: Hashable, Sendable, JSON.Coded {
        public var carrierRiskCategory: String?
        public var numberBlocked: Bool?
        public var numberBlockedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("number_blocked_last_3_months")
        public var numberBlockedLast3Months: Bool?
        public var smsPumpingRiskScore: Int64?
        public var errorCode: Int64?

        public init(
            carrierRiskCategory: String? = nil,
            numberBlocked: Bool? = nil,
            numberBlockedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            numberBlockedLast3Months: Bool? = nil,
            smsPumpingRiskScore: Int64? = nil,
            errorCode: Int64? = nil
        ) {
            self.carrierRiskCategory = carrierRiskCategory
            self.numberBlocked = numberBlocked
            self.numberBlockedDate = numberBlockedDate
            self.numberBlockedLast3Months = numberBlockedLast3Months
            self.smsPumpingRiskScore = smsPumpingRiskScore
            self.errorCode = errorCode
        }
    }
}
