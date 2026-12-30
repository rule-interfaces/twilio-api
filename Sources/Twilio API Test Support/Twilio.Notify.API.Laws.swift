public import Twilio_API_Notify

extension Twilio.Notify.API {
    public enum Laws {}
}

extension Twilio.Notify.API.Laws {
    public static func reads(_ call: Twilio.Notify.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Notify.API.router)
    }
}
