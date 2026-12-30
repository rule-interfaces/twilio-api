public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationAttemptsSummary: Hashable, Sendable, JSON.Coded {
        public var totalAttempts: Int64?
        public var totalConverted: Int64?
        public var totalUnconverted: Int64?
        public var conversionRatePercentage: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            totalAttempts: Int64? = nil,
            totalConverted: Int64? = nil,
            totalUnconverted: Int64? = nil,
            conversionRatePercentage: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.totalAttempts = totalAttempts
            self.totalConverted = totalConverted
            self.totalUnconverted = totalUnconverted
            self.conversionRatePercentage = conversionRatePercentage
            self.url = url
        }
    }
}
