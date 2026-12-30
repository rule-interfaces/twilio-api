public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSourceDetails: Hashable, Sendable, JSON.Coded {
        public let type: Twilio.Knowledge.FileSourceDetails.TypeValue
        @Named("fileName")
        public var fileName: String
        @Named("fileSize")
        public var fileSize: Int64
        @Named("mimeType")
        public var mimeType: Twilio.Knowledge.FileSourceDetails.MimeType
        @Named("importUrl")
        public var importUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("uploadExpiration")
        public var uploadExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            fileName: String,
            fileSize: Int64,
            mimeType: Twilio.Knowledge.FileSourceDetails.MimeType,
            importUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            uploadExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.fileName = fileName
            self.fileSize = fileSize
            self.mimeType = mimeType
            self.importUrl = importUrl
            self.uploadExpiration = uploadExpiration
            self.type = .file
        }

        private init(
            type: Twilio.Knowledge.FileSourceDetails.TypeValue,
            fileName: String,
            fileSize: Int64,
            mimeType: Twilio.Knowledge.FileSourceDetails.MimeType,
            importUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?,
            uploadExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.type = type
            self.fileName = fileName
            self.fileSize = fileSize
            self.mimeType = mimeType
            self.importUrl = importUrl
            self.uploadExpiration = uploadExpiration
        }
    }
}

extension Twilio.Knowledge.FileSourceDetails.TypeValue {
    public var description: String { rawValue }
}

extension Twilio.Knowledge.FileSourceDetails.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text/csv": .textCsv
            case "text/markdown": .textMarkdown
            case "application/pdf": .applicationPdf
            case "text/tab-separated-values": .textTabSeparatedValues
            case "text/plain": .textPlain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textCsv: "text/csv"
        case .textMarkdown: "text/markdown"
        case .applicationPdf: "application/pdf"
        case .textTabSeparatedValues: "text/tab-separated-values"
        case .textPlain: "text/plain"
        case .other(let value): value
        }
    }
}

extension Twilio.Knowledge.FileSourceDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file = "File"
    }
}

extension Twilio.Knowledge.FileSourceDetails {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textCsv
        case textMarkdown
        case applicationPdf
        case textTabSeparatedValues
        case textPlain
        case other(String)
    }
}
