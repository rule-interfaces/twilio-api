public import Twilio_API_Wireless

extension Twilio.Wireless.API {
    public enum Laws {}
}

extension Twilio.Wireless.API.Laws {
    public static func reads(_ call: Twilio.Wireless.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Wireless.API.router)
    }
}
