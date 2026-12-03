//
//  Copyright (c) Ascensio System SIA 2026
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
import Foundation

/** The field keys the user changed in the editor. */
public struct SetFormFieldChangesRequest: Sendable, Codable, Hashable {

    public static let versionRule = NumericRule<Int>(minimum: 1, exclusiveMinimum: false, maximum: 2147483647, exclusiveMaximum: false, multipleOf: nil)
    public static let sequenceRule = NumericRule<Int64>(minimum: 0, exclusiveMinimum: false, maximum: 9007199254740991, exclusiveMaximum: false, multipleOf: nil)
    public static let sessionIdRule = StringRule(minLength: 0, maxLength: 64, pattern: "^[A-Za-z0-9_-]+$")
    public static let renamesRule = ArrayRule(minItems: nil, maxItems: 500, uniqueItems: false)
    /** The version of the form the editor opened; the old keys are the keys of that version. */
    public var version: Int?
    /** The number of this report within the editor session, growing with each one, such as the time it was taken in  milliseconds. */
    public var sequence: Int64?
    /** The editor session the report comes from: an id the editor makes up once each time it opens the form, such as a  GUID, of letters, digits, hyphens and underscores. */
    public var sessionId: String?
    /** Every field whose key the user changed since the editor opened the form, told apart by the field id the editor  keeps, with the key it had in the opened version and the key it has now; empty when no key changed. */
    public var renames: [FormFieldKeyChangeRequest]

    public init(version: Int? = nil, sequence: Int64? = nil, sessionId: String? = nil, renames: [FormFieldKeyChangeRequest]) {
        self.version = version
        self.sequence = sequence
        self.sessionId = sessionId
        self.renames = renames
    }

    public enum CodingKeys: String, CodingKey, CaseIterable {
        case version
        case sequence
        case sessionId
        case renames
    }

    // Encodable protocol methods

    public func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(version, forKey: .version)
        try container.encodeIfPresent(sequence, forKey: .sequence)
        try container.encodeIfPresent(sessionId, forKey: .sessionId)
        try container.encode(renames, forKey: .renames)
    }
}

