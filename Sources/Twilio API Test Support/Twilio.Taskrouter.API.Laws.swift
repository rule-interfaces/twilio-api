public import Twilio_API_Taskrouter

extension Twilio.Taskrouter.API {
    public enum Laws {}
}

extension Twilio.Taskrouter.API.Laws {
    public static func reads(_ call: Twilio.Taskrouter.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Taskrouter.API.router)
    }
}
