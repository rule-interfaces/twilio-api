public import Twilio_API_Marketplace

extension Twilio.Marketplace.API {
    public enum Laws {}
}

extension Twilio.Marketplace.API.Laws {
    public static func reads(_ call: Twilio.Marketplace.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Marketplace.API.router)
    }
}
