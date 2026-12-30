import Byte
import File_System
import JSON
import Testing

enum Examples {}

extension Examples {

    typealias Reading = @Sendable (JSON) throws(JSON.Error) -> Bool

    static func reading<Value: JSON.Coded & Equatable & SendableMetatype>(
        _ type: Value.Type
    ) -> Reading where Value.Codec: SendableMetatype, Value.Codec.Failure == JSON.Error {
        { (json: JSON) throws(JSON.Error) in
            let value = try Value.coder.parse(json: json)
            return try Value.coder.parse(json: Value.coder.json(value)) == value
        }
    }

    static let readings: [String: Reading] = [
        accounts, api, bulkexports, chat, content, conversations, events, flex,
        frontline, organizations, iam, insights, intelligence, ipmessaging, knowledge, lookups,
        marketplace, memory, messaging, monitor, notify, numbers, oauth, preview,
        pricing, proxy, routes, serverless, studio, supersim, sync, taskrouter,
        trunking, trusthub, verify, video, voice, webhooks, wireless,
    ].reduce(into: [:]) { all, part in all.merge(part) { first, _ in first } }
}

extension Examples {

    struct Example {
        var place: String
        var schema: String
        var json: JSON
    }

    private static let folder = #filePath.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "/" || $0 == "\\" }).dropLast(2)
        .joined(separator: "/")

    private static func members(_ json: JSON) -> [(key: String, value: JSON)] { json.object ?? [] }

    private static func name(_ schema: JSON) throws(JSON.Error) -> String? {
        let reference = schema["$ref"]
        return reference.isString ? try String.coder.parse(json: reference).split(separator: "/").last.map(String.init) : nil
    }

    private static func parts(_ json: JSON, _ schema: JSON) throws(JSON.Error) -> [(schema: String, json: JSON)] {
        if let name = try name(schema) { return [(name, json)] }
        if let name = try name(schema["items"]) { return (json.array ?? []).map { (name, $0) } }
        var parts: [(schema: String, json: JSON)] = []
        for (key, property) in members(schema["properties"]) {
            guard let name = try name(property["items"]) else { continue }
            for element in json[key].array ?? [] { parts.append((name, element)) }
        }
        return parts
    }

    static func all(in file: String) throws -> [Example] {
        let bytes = try #require(try File(File.Path("\(folder)/Fixtures/twilio_\(file).json")).read.existing())
        let description = try JSON.parse(String(decoding: bytes.map(\.underlying), as: UTF8.self))
        var examples: [Example] = []
        for (path, item) in members(description["paths"]) {
            for (method, operation) in members(item) {
                for (status, reply) in members(operation["responses"]) where status.hasPrefix("2") {
                    let media = reply["content"]["application/json"]
                    let given = members(media["examples"]).map { $0.value["value"] } + [media["example"]]
                    for example in given where !example.isNull {
                        for part in try parts(example, media["schema"]) where part.json.isObject {
                            examples.append(.init(place: "\(method) \(path) \(status)", schema: "\(file) \(part.schema)", json: part.json))
                        }
                    }
                }
            }
        }
        return examples
    }
}
