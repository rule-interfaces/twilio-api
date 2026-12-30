public import Twilio_API_Proxy

extension Twilio.Proxy.API {
    public enum Laws {}
}

extension Twilio.Proxy.API.Laws {
    public static func reads(_ call: Twilio.Proxy.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Proxy.API.router)
    }
}
