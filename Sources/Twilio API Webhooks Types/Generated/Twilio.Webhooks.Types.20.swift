public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Webhooks {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestResult: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var result: Twilio.Webhooks.TestDeliveryResult
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, result: Twilio.Webhooks.TestDeliveryResult, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.url = url
            self.result = result
            self.createdAt = createdAt
        }
    }
}
