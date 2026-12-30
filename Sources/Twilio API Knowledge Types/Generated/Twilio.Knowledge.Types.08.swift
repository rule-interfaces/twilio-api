public import JSON

extension Twilio.Knowledge {
    public enum KnowledgeSourceTypes: Hashable, Sendable, JSON.Coded {
        indirect case textSourceDetails(Twilio.Knowledge.TextSourceDetails)
        indirect case webSourceDetails(Twilio.Knowledge.WebSourceDetails)
        indirect case fileSourceDetails(Twilio.Knowledge.FileSourceDetails)
        case other(JSON)
    }
}

extension Twilio.Knowledge.KnowledgeSourceTypes {
    public static var coder: Twilio.Knowledge.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("File") { return .fileSourceDetails(try Twilio.Knowledge.FileSourceDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Text") { return .textSourceDetails(try Twilio.Knowledge.TextSourceDetails.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Web") { return .webSourceDetails(try Twilio.Knowledge.WebSourceDetails.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textSourceDetails(let value): try Twilio.Knowledge.TextSourceDetails.coder.json(value)
                case .webSourceDetails(let value): try Twilio.Knowledge.WebSourceDetails.coder.json(value)
                case .fileSourceDetails(let value): try Twilio.Knowledge.FileSourceDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
