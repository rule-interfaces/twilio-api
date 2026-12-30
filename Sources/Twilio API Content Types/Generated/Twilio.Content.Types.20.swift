public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioPay: Hashable, Sendable, JSON.Coded {
        public var paymentId: String
        public var body: String
        public var merchantName: String
        public var countryCode: String
        public var currencyCode: String
        public var items: String
        public var totalAmount: String
        public var merchantIdentifier: String?
        public var paymentUrl: String?
        public var pix: Twilio.Content.PayPix?
        public var boleto: Twilio.Content.PayBoleto?
        public var paymentLink: Twilio.Content.PayPaymentLink?
        public var paymentOffsiteCard: Twilio.Content.PayPaymentOffsiteCard?
        public var orderExpiration: String?
        public var orderExpirationDescription: String?
        public var subtotalAmount: String?
        public var totalLabel: String?

        public init(
            paymentId: String,
            body: String,
            merchantName: String,
            countryCode: String,
            currencyCode: String,
            items: String,
            totalAmount: String,
            merchantIdentifier: String? = nil,
            paymentUrl: String? = nil,
            pix: Twilio.Content.PayPix? = nil,
            boleto: Twilio.Content.PayBoleto? = nil,
            paymentLink: Twilio.Content.PayPaymentLink? = nil,
            paymentOffsiteCard: Twilio.Content.PayPaymentOffsiteCard? = nil,
            orderExpiration: String? = nil,
            orderExpirationDescription: String? = nil,
            subtotalAmount: String? = nil,
            totalLabel: String? = nil
        ) {
            self.paymentId = paymentId
            self.body = body
            self.merchantName = merchantName
            self.countryCode = countryCode
            self.currencyCode = currencyCode
            self.items = items
            self.totalAmount = totalAmount
            self.merchantIdentifier = merchantIdentifier
            self.paymentUrl = paymentUrl
            self.pix = pix
            self.boleto = boleto
            self.paymentLink = paymentLink
            self.paymentOffsiteCard = paymentOffsiteCard
            self.orderExpiration = orderExpiration
            self.orderExpirationDescription = orderExpirationDescription
            self.subtotalAmount = subtotalAmount
            self.totalLabel = totalLabel
        }
    }
}
