public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsMetadataResponse: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var cubes: [Twilio.Insights.InsightsMetadataResponse.Cubes]?

        public init(domain: String? = nil, cubes: [Twilio.Insights.InsightsMetadataResponse.Cubes]? = nil) {
            self.domain = domain
            self.cubes = cubes
        }
    }
}

extension Twilio.Insights.InsightsMetadataResponse.Cubes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Measures: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        public var aggregation: String?

        public init(name: String, type: String, description: String? = nil, aggregation: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
            self.aggregation = aggregation
        }
    }
}

extension Twilio.Insights.InsightsMetadataResponse.Cubes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?

        public init(name: String, type: String, description: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
        }
    }
}

extension Twilio.Insights.InsightsMetadataResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cubes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var measures: [Twilio.Insights.InsightsMetadataResponse.Cubes.Measures]
        public var dimensions: [Twilio.Insights.InsightsMetadataResponse.Cubes.Dimensions]
        public var description: String?

        public init(
            name: String,
            measures: [Twilio.Insights.InsightsMetadataResponse.Cubes.Measures],
            dimensions: [Twilio.Insights.InsightsMetadataResponse.Cubes.Dimensions],
            description: String? = nil
        ) {
            self.name = name
            self.measures = measures
            self.dimensions = dimensions
            self.description = description
        }
    }
}
