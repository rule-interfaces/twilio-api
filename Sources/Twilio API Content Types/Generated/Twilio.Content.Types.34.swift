public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPaymentOffsiteCard: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Content.PayPaymentOffsiteCard.TypeValue
        public var offsiteCardPay: Twilio.Content.PayOffsiteCardPay

        public init(offsiteCardPay: Twilio.Content.PayOffsiteCardPay) {
            self.offsiteCardPay = offsiteCardPay
            self.type = .offsiteCardPay
        }

        private init(type: Twilio.Content.PayPaymentOffsiteCard.TypeValue, offsiteCardPay: Twilio.Content.PayOffsiteCardPay) {
            self.type = type
            self.offsiteCardPay = offsiteCardPay
        }
    }
}

extension Twilio.Content.PayPaymentOffsiteCard.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Content.PayPaymentOffsiteCard {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case offsiteCardPay = "OFFSITE_CARD_PAY"
    }
}
