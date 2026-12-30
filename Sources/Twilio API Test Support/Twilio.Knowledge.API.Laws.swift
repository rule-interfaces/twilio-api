public import Twilio_API_Knowledge

extension Twilio.Knowledge.API {
    public enum Laws {}
}

extension Twilio.Knowledge.API.Laws {
    public static func reads(_ call: Twilio.Knowledge.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Knowledge.API.router)
    }
}
