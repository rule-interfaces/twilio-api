public import Twilio_API_Pricing

extension Twilio.Pricing.API {
    public enum Laws {}
}

extension Twilio.Pricing.API.Laws {
    public static func reads(_ call: Twilio.Pricing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Pricing.API.router)
    }
}
