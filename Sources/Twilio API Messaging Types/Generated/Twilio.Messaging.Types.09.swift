public import JSON

extension Twilio.Messaging {
    public enum V1ServiceUsAppToPersonResponse: Hashable, Sendable, JSON.Coded {
        indirect case v1ServiceUsAppToPerson(Twilio.Messaging.V1ServiceUsAppToPerson)
        indirect case v1ServiceUsAppToPersonV2(Twilio.Messaging.V1ServiceUsAppToPersonV2)
        case other(JSON)
    }
}

extension Twilio.Messaging.V1ServiceUsAppToPersonResponse {
    public static var coder: Twilio.Messaging.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .v1ServiceUsAppToPerson(try Twilio.Messaging.V1ServiceUsAppToPerson.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .v1ServiceUsAppToPersonV2(try Twilio.Messaging.V1ServiceUsAppToPersonV2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .v1ServiceUsAppToPerson(let value): try Twilio.Messaging.V1ServiceUsAppToPerson.coder.json(value)
                case .v1ServiceUsAppToPersonV2(let value): try Twilio.Messaging.V1ServiceUsAppToPersonV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
