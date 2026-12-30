public import Twilio_API_Studio

extension Twilio.Studio.API {
    public enum Laws {}
}

extension Twilio.Studio.API.Laws {
    public static func reads(_ call: Twilio.Studio.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Studio.API.router)
    }
}
